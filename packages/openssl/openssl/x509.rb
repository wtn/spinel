# OpenSSL::X509::Certificate -- a certificate is its DER, the way a key is its
# bytes (#9341). The spellings are CRuby's: new and load read PEM or DER, and
# to_der and to_pem write it back out.
#
# A certificate is also built here, as CRuby builds one: Certificate.new with
# no argument, the setters (version, serial, subject, issuer, not_before,
# not_after, public_key), then #sign with an EC or RSA key; and its fields
# are read back with the same names, from the DER, so a certificate that was
# loaded and one that was built answer alike. Extensions are made by an
# ExtensionFactory and added with #add_extension; a certificate request is
# an X509::Request, with its Attributes. The rest of X509 this package does
# not define is CRuby's NoMethodError.
#
# The PEM is parsed once, in C, where it crosses the boundary, and nothing on
# the C side outlives the call: there is no X509 * to free and no handle to
# run out of. An abandoned certificate costs its bytes. A certificate that
# has not been signed yet cannot be encoded at all, so it is its fields until
# #sign makes its DER from them; a change to one that has a DER is made to the
# DER, which keeps its old signature until it is signed again, as in CRuby.
module OpenSSL
  module X509
    class CertificateError < OpenSSLError
    end

    # What X509::Store#add_cert raises (openssl.rb).
    class StoreError < OpenSSLError
    end

    class NameError < OpenSSLError
    end

    class ExtensionError < OpenSSLError
    end

    # An extension is its DER, as a certificate is, and its readers ask
    # libcrypto for the name and the printed value, as CRuby's do. One is read
    # from a certificate, made by an ExtensionFactory, or made from a DER, or
    # from an OID, the bytes of the value and whether it is critical; the
    # setters are not here.
    class Extension
      def initialize(oid, value = nil, critical = false)
        if value.nil?
          @der = String.new(OpenSSL.send(:comparison_string, oid)).b
        else
          data = ASN1::ObjectId.new(oid).to_der
          data << "\x01\x01\xff".b if critical
          data << ASN1::OctetString.new(value).to_der
          @der = Native.asn1_der(16, data, 0)
        end
        read("c")
      end

      def oid = read("o")
      def value = read("v")
      def value_der = read("d")
      def critical? = read("c") == "1"
      def to_der = @der.dup

      def to_a = [oid, value, critical?]
      def to_h = { "oid" => oid, "value" => value, "critical" => critical? }

      def to_s
        str = oid + " = "
        str << "critical, " if critical?
        str << value.gsub("\n", ", ")
      end

      def ==(other)
        return false unless other.is_a?(Extension)
        to_der == other.to_der
      end

      private

      def read(code)
        out = Native.x509_ext_field(@der, code.ord)
        raise ExtensionError, Native.last_error if out.empty?
        out.byteslice(1, out.bytesize - 1)
      end
    end

    class AttributeError < OpenSSLError
    end

    class RequestError < OpenSSLError
    end

    # Not CRuby's: a list of DERs as the C takes and answers one, each a
    # 4-byte big-endian length and the DER.
    def self.pack_list(ders)
      out = "".b
      ders.each { |der| out << [der.bytesize].pack("N") << der.b }
      out
    end

    def self.unpack_list(blob)
      out = []
      at = 0
      while at < blob.bytesize
        len = blob.byteslice(at, 4).unpack1("N")
        out << blob.byteslice(at + 4, len)
        at += 4 + len
      end
      out
    end

    # Not CRuby's: a key as the C takes it, for Certificate and Request. The
    # SubjectPublicKeyInfo DER of an EC or RSA key's public half.
    def self.key_spki(key)
      if key.is_a?(PKey::EC)
        key.public_to_der
      elsif key.is_a?(PKey::RSA)
        key.public_key.to_der
      else
        raise TypeError, "wrong argument type #{key.class} (expected OpenSSL/PKey)"
      end
    end

    # A private key as the C takes it, as SSLContext hands one over: an EC
    # key as its curve and scalar, an RSA key as no curve and its PKCS#1
    # DER.
    def self.key_material(key)
      if key.is_a?(PKey::EC)
        [key.curve, key.private_key_bytes]
      elsif key.is_a?(PKey::RSA)
        ["", key.to_der]
      else
        raise TypeError, "wrong argument type #{key.class} (expected OpenSSL/PKey)"
      end
    end

    # A distinguished name, which is its DER, as a certificate is: each entry
    # added is added to the DER in C, and to_s, to_a and the comparisons read
    # it back.
    class Name
      DEFAULT_OBJECT_TYPE = ASN1::UTF8STRING
      # The type an entry is given when none is named, by its field: CRuby's
      # template, UTF8STRING for any field not in it.
      OBJECT_TYPE_TEMPLATE = Hash.new(DEFAULT_OBJECT_TYPE).update(
        "C" => ASN1::PRINTABLESTRING,
        "countryName" => ASN1::PRINTABLESTRING,
        "serialNumber" => ASN1::PRINTABLESTRING,
        "dnQualifier" => ASN1::PRINTABLESTRING,
        "DC" => ASN1::IA5STRING,
        "domainComponent" => ASN1::IA5STRING,
        "emailAddress" => ASN1::IA5STRING
      )

      # "/CN=x/O=y", or "CN=x, O=y", as CRuby's parse_openssl reads it.
      def self.parse_openssl(str, template = OBJECT_TYPE_TEMPLATE)
        str = OpenSSL.send(:comparison_string, str)
        ary = if str.start_with?("/")
                str.byteslice(1, str.bytesize - 1).split("/").map { |i| i.split("=", 2) }
              else
                str.split(",").map { |i| i.strip.split("=", 2) }
              end
        new(ary, template)
      end

      def self.parse(str, template = OBJECT_TYPE_TEMPLATE) = parse_openssl(str, template)

      # No argument, an Array of [field, value] or [field, value, type], or
      # a name's DER.
      def initialize(name = nil, template = OBJECT_TYPE_TEMPLATE)
        @der = "\x30\x00".b
        if name.is_a?(Array)
          # an entry's own type, else the template's, else UTF8STRING, as
          # CRuby's: a template without the field does not mean add_entry's
          name.each do |e|
            type = e[2]
            type = template[e[0]] if type.nil?
            type = DEFAULT_OBJECT_TYPE if type.nil?
            add_entry(e[0], e[1], type)
          end
        elsif !name.nil?
          der = Native.x509_name_der(OpenSSL.send(:comparison_string, name))
          raise NameError, Native.last_error if der.empty?
          @der = der
        end
      end

      def add_entry(oid, value, type = nil)
        oid = OpenSSL.send(:comparison_string, oid)
        value = OpenSSL.send(:comparison_string, value)
        type = OBJECT_TYPE_TEMPLATE[oid] if type.nil?
        der = Native.x509_name_add(@der, oid, value, type)
        raise NameError, Native.last_error if der.empty?
        @der = der
        self
      end

      def to_s = Native.x509_name_oneline(@der)

      # [[short name, value, type], ...], as CRuby answers.
      def to_a
        blob = Native.x509_name_entries(@der)
        out = []
        at = 0
        while at < blob.bytesize
          parts = []
          3.times do
            len = blob.byteslice(at, 4).unpack1("N")
            parts << blob.byteslice(at + 4, len)
            at += 4 + len
          end
          out << [parts[0], parts[1], parts[2].to_i]
        end
        out
      end

      def to_der = @der.dup

      def cmp(other)
        raise TypeError, "wrong argument type #{other.class} (expected OpenSSL/X509/NAME)" unless other.is_a?(Name)
        Native.x509_name_cmp(@der, other.to_der)
      end

      def <=>(other)
        return nil unless other.is_a?(Name)
        cmp(other)
      end

      def ==(other)
        return false unless other.is_a?(Name)
        cmp(other) == 0
      end
    end

    class Certificate
      # Every certificate in a PEM string, in order: for a fullchain.pem, the
      # leaf and then the certificates that issued it. A DER string holds one
      # certificate, and answers an Array of that one, as in CRuby.
      def self.load(data)
        blob = Native.x509_load(data)
        raise CertificateError, Native.last_error if blob.empty?
        certs = []
        at = 0
        while at < blob.bytesize
          len = blob.byteslice(at, 4).unpack1("N")
          certs << new(blob.byteslice(at + 4, len))
          at += 4 + len
        end
        certs
      end

      # PEM or DER, as in CRuby, and the DER is what is kept; or nothing, for
      # a certificate to build, which is its fields until #sign.
      def initialize(data = nil)
        @fields = {}
        if data.nil?
          @der = nil
        else
          @der = Native.x509_der(data)
          raise CertificateError, Native.last_error if @der.empty?
        end
      end

      # A copy, as CRuby answers a new String each call: a caller that changes
      # what it was given does not change the certificate. A certificate that
      # has never been signed has no DER, and raises what CRuby raises.
      def to_der
        return @der.dup if @der
        der = Native.x509_build("", field_records, "", "", "")
        raise CertificateError, Native.last_error if der.empty?
        der
      end

      def to_pem
        Native.x509_pem(to_der)
      end

      def version = @der ? field("v").to_i : (@fields["v"] || "0").to_i

      def version=(version)
        n = version.to_int
        raise CertificateError, "version must be >= 0!" if n < 0
        change("v", n.to_s)
        version
      end

      def serial = BN.new(@der ? field("s") : (@fields["s"] || "0"))

      # An Integer or a BN, as CRuby's num_to_asn1integer takes: nothing is
      # converted, so a Float, a String or an object with #to_int is the
      # TypeError CRuby raises. An Integer goes to its text as it is; a Bignum
      # held in a boxed slot has no sp_int to pass through (#to_int raises
      # RangeError there outside --int-overflow=promote).
      def serial=(serial)
        raise TypeError, "Can't convert nil into Integer" if serial.nil?
        n = serial.is_a?(BN) ? serial.to_i : serial
        raise TypeError, "Cannot convert into OpenSSL::BN" unless n.is_a?(::Integer)
        change("s", n.to_s)
        serial
      end

      def subject = name_field("S")
      def issuer = name_field("I")

      def subject=(name)
        change("S", name_der(name))
        name
      end

      def issuer=(name)
        change("I", name_der(name))
        name
      end

      def not_before = time_field("b")
      def not_after = time_field("a")

      def not_before=(time)
        change("b", seconds(time).to_s)
        time
      end

      def not_after=(time)
        change("a", seconds(time).to_s)
        time
      end

      # The key the certificate carries, public only, as CRuby answers it.
      def public_key
        spki = @der ? field("k") : (@fields["k"] || "")
        raise CertificateError, "unable to load the certificate's public key" if spki.empty?
        PKey.read(spki)
      end

      def public_key=(key)
        change("k", X509.key_spki(key))
        key
      end

      # The certificate's extensions, in its order, each a new Extension.
      def extensions
        X509.unpack_list(extension_list).map { |der| Extension.new(der) }
      end

      # The certificate's signature algorithm as OpenSSL names it
      # ("sha256WithRSAEncryption", "ecdsa-with-SHA384", "ED25519", ...).
      # An unsigned certificate has none, and raises OpenSSLError as CRuby does.
      def signature_algorithm
        raise OpenSSLError, "OBJ_obj2txt" unless @der
        out = Native.x509_field(@der, "g".ord)
        raise OpenSSLError, Native.last_error if out.empty?
        out
      end

      # Signs the certificate with the key's private half over the digest,
      # given by its name or as an OpenSSL::Digest, and answers self.
      def sign(key, digest)
        curve, bytes = X509.key_material(key)
        raise ArgumentError, "private key is needed" unless key.private?
        md = digest.is_a?(OpenSSL::Digest) ? digest.name : OpenSSL.send(:comparison_string, digest)
        der = Native.x509_build(@der || "", @der ? "" : field_records, curve, bytes, md)
        raise CertificateError, Native.last_error if der.empty?
        @der = der
        @fields = {}
        self
      end

      # Whether the key's public half verifies the certificate's signature.
      def verify(key)
        rc = Native.x509_verify(to_der, X509.key_spki(key))
        raise CertificateError, Native.last_error if rc < 0
        rc == 1
      end

      def extensions=(exts)
        ders = []
        exts.each do |ext|
          raise TypeError, "wrong argument type #{ext.class} (expected OpenSSL/X509/EXTENSION)" unless ext.is_a?(Extension)
          ders << ext.to_der
        end
        change("e", X509.pack_list(ders))
        exts
      end

      def add_extension(ext)
        raise TypeError, "wrong argument type #{ext.class} (expected OpenSSL/X509/EXTENSION)" unless ext.is_a?(Extension)
        change("e", extension_list.b + X509.pack_list([ext.to_der]))
        ext
      end

      # Not CRuby's: the certificate as ExtensionFactory hands one to the C, its
      # DER, or the fields of one that has none yet.
      def native_parts = [@der || "", @der ? "" : field_records]

      private

      # A change to a certificate with a DER is made to the DER; one without
      # is held until #sign builds the DER.
      def change(code, bytes)
        if @der
          der = Native.x509_build(@der, record(code, bytes), "", "", "")
          raise CertificateError, Native.last_error if der.empty?
          @der = der
        else
          @fields[code] = bytes
        end
      end

      # The extensions, each a 4-byte length and its DER, empty for none: of
      # the DER, or the ones added to a certificate that has none yet.
      def extension_list
        return @fields["e"] || "" unless @der
        blob = Native.x509_extensions(@der)
        raise CertificateError, Native.last_error if blob.empty?
        blob.byteslice(4, blob.bytesize - 4)
      end

      def record(code, bytes) = "#{code}#{[bytes.bytesize].pack("N")}".b + bytes.b

      def field_records
        out = "".b
        @fields.each { |code, bytes| out << record(code, bytes) }
        out
      end

      def field(code)
        out = Native.x509_field(@der, code.ord)
        raise CertificateError, Native.last_error if out.empty? && code != "b" && code != "a"
        out
      end

      def name_field(code)
        der = @der ? field(code) : @fields[code]
        der.nil? ? Name.new : Name.new(der)
      end

      def time_field(code)
        secs = @der ? field(code) : (@fields[code] || "")
        raise ASN1::ASN1Error, "ASN1_TIME_to_tm" if secs.empty?
        Time.at(secs.to_i).utc
      end

      def name_der(name)
        raise TypeError, "wrong argument type #{name.class} (expected OpenSSL/X509/NAME)" unless name.is_a?(Name)
        name.to_der
      end

      def seconds(time)
        time.is_a?(Integer) ? time : time.to_i
      end
    end

    # CRuby's: makes an Extension from OpenSSL's configuration syntax, with
    # the issuer and the subject certificate for the values that read them
    # (subjectKeyIdentifier = hash, authorityKeyIdentifier = keyid). The
    # subject request, the CRL and the config are kept and not read.
    class ExtensionFactory
      attr_reader :issuer_certificate, :subject_certificate, :subject_request, :crl
      attr_accessor :config

      def initialize(issuer_cert = nil, subject_cert = nil, subject_req = nil, crl = nil)
        @issuer_certificate = nil
        @subject_certificate = nil
        @subject_request = nil
        @crl = nil
        @config = nil
        self.issuer_certificate = issuer_cert unless issuer_cert.nil?
        self.subject_certificate = subject_cert unless subject_cert.nil?
        self.subject_request = subject_req unless subject_req.nil?
        self.crl = crl unless crl.nil?
      end

      def issuer_certificate=(cert)
        raise TypeError, "wrong argument type #{cert.class} (expected OpenSSL/X509)" unless cert.is_a?(Certificate)
        @issuer_certificate = cert
      end

      def subject_certificate=(cert)
        raise TypeError, "wrong argument type #{cert.class} (expected OpenSSL/X509)" unless cert.is_a?(Certificate)
        @subject_certificate = cert
      end

      def subject_request=(req)
        raise TypeError, "wrong argument type #{req.class} (expected OpenSSL/X509/REQ)" unless req.is_a?(Request)
        @subject_request = req
      end

      def crl=(crl)
        @crl = crl
      end

      # (oid, value) or (oid, value, critical), or one Array, Hash or
      # "oid = value" String holding them, as CRuby takes.
      def create_extension(spec, value = nil, critical = false)
        return create_ext(spec, value, critical) unless value.nil?
        if spec.is_a?(Array)
          raise ExtensionError, "unexpected array form" if spec.size > 3
          create_ext(spec[0], spec[1], spec[2])
        elsif spec.is_a?(Hash)
          create_ext(spec["oid"], spec["value"], spec["critical"])
        else
          parts = OpenSSL.send(:comparison_string, spec).split("=", 2)
          raise NoMethodError, "undefined method 'strip!' for nil" if parts.size < 2
          create_ext(parts[0].strip, parts[1].strip)
        end
      end

      def create_ext(oid, value, critical = false)
        oid = OpenSSL.send(:comparison_string, oid)
        value = OpenSSL.send(:comparison_string, value)
        issuer = @issuer_certificate ? @issuer_certificate.native_parts : ["", ""]
        subject = @subject_certificate ? @subject_certificate.native_parts : ["", ""]
        have = (@issuer_certificate ? 1 : 0) | (@subject_certificate ? 2 : 0)
        der = Native.x509_ext_create(oid, value, critical ? 1 : 0, issuer[0], issuer[1], subject[0], subject[1], have)
        raise ExtensionError, Native.last_error if der.empty?
        Extension.new(der)
      end
    end

    # An attribute of a request: an OID and a SET of values, kept as the DER
    # of each. new takes the attribute's DER, or the OID and an ASN1::Set.
    class Attribute
      def initialize(oid, value = nil)
        if value.nil?
          der = String.new(OpenSSL.send(:comparison_string, oid))
          first = Native.asn1_decode_info(der, 0, der.bytesize, 1)
          last = Native.asn1_decode_info(der, 0, der.bytesize, 2)
          split = Native.asn1_decode_info(der, first, last, 2)
          raise AttributeError, "d2i_X509_ATTRIBUTE" if Native.asn1_decode_info(der, first, last, 0) != 6
          @oid_der = der.byteslice(first, split - first)
          @value_der = der.byteslice(split, last - split)
        else
          self.oid = oid
          self.value = value
        end
      end

      # The short name, or the dotted OID where OpenSSL has no name for it.
      def oid
        name = Native.asn1_decode_value(@oid_der, 6)
        name.byteslice(1, name.bytesize - 1)
      end

      def oid=(oid)
        begin
          @oid_der = ASN1::ObjectId.new(OpenSSL.send(:comparison_string, oid)).to_der
        rescue ASN1::ASN1Error
          raise AttributeError, "unknown object name"
        end
        oid
      end

      # The values, decoded again each call, as CRuby answers them.
      def value = ASN1.decode(@value_der)

      def value=(value)
        unless value.is_a?(ASN1::ASN1Data)
          raise TypeError, "wrong argument (#{value.class})! (Expected kind of OpenSSL::ASN1::ASN1Data)"
        end
        raise AttributeError, "attribute value must be ASN1::Set" unless value.is_a?(ASN1::Set)
        @value_der = value.to_der
        value
      end

      def to_der = Native.asn1_der(16, @oid_der + @value_der, 0)

      def ==(other)
        return false unless other.is_a?(Attribute)
        to_der == other.to_der
      end
    end

    # A certificate request (PKCS#10), built and read as a Certificate is:
    # Request.new with no argument, the setters (version, subject,
    # public_key, attributes), then #sign with an EC or RSA key; or
    # Request.new with a request's PEM or DER. A request that has not been
    # signed has no DER, and to_der raises as CRuby's does.
    class Request
      def initialize(data = nil)
        @fields = {}
        if data.nil?
          @der = nil
        else
          @der = Native.x509_req_der(OpenSSL.send(:comparison_string, data))
          raise RequestError, Native.last_error if @der.empty?
        end
      end

      def to_der
        return @der.dup if @der
        der = Native.x509_req_build("", field_records, "", "", "")
        raise RequestError, Native.last_error if der.empty?
        der
      end

      def to_pem
        Native.x509_req_pem(to_der)
      end

      def to_s = to_pem

      def version = (@der ? field("v") : (@fields["v"] || "0")).to_i

      def version=(version)
        n = version.to_int
        raise RequestError, "version must be >= 0!" if n < 0
        change("v", n.to_s)
        version
      end

      def subject
        der = @der ? field("S") : @fields["S"]
        der.nil? ? Name.new : Name.new(der)
      end

      def subject=(name)
        raise TypeError, "wrong argument type #{name.class} (expected OpenSSL/X509/NAME)" unless name.is_a?(Name)
        change("S", name.to_der)
        name
      end

      # The key the request carries, public only, as CRuby answers it.
      def public_key
        spki = @der ? Native.x509_req_field(@der, "k".ord) : (@fields["k"] || "")
        raise RequestError, "X509_REQ_get_pubkey" if spki.empty?
        PKey.read(spki)
      end

      def public_key=(key)
        change("k", X509.key_spki(key))
        key
      end

      def attributes
        blob = @der ? Native.x509_req_field(@der, "A".ord) : (@fields["A"] || "")
        X509.unpack_list(blob).map { |der| Attribute.new(der) }
      end

      def attributes=(attrs)
        ders = []
        attrs.each do |attr|
          raise TypeError, "wrong argument type #{attr.class} (expected OpenSSL/X509/ATTRIBUTE)" unless attr.is_a?(Attribute)
          ders << attr.to_der
        end
        change("A", X509.pack_list(ders))
        attrs
      end

      def add_attribute(attr)
        raise TypeError, "wrong argument type #{attr.class} (expected OpenSSL/X509/ATTRIBUTE)" unless attr.is_a?(Attribute)
        blob = @der ? Native.x509_req_field(@der, "A".ord) : (@fields["A"] || "")
        change("A", blob.b + X509.pack_list([attr.to_der]))
        attr
      end

      def signature_algorithm
        raise OpenSSLError, "OBJ_obj2txt" unless @der
        out = Native.x509_req_field(@der, "g".ord)
        raise OpenSSLError, Native.last_error if out.empty?
        out
      end

      # Signs the request with the key's private half over the digest, given
      # by its name or as an OpenSSL::Digest, and answers self.
      def sign(key, digest)
        curve, bytes = X509.key_material(key)
        raise ArgumentError, "private key is needed" unless key.private?
        md = digest.is_a?(OpenSSL::Digest) ? digest.name : OpenSSL.send(:comparison_string, digest)
        der = Native.x509_req_build(@der || "", @der ? "" : field_records, curve, bytes, md)
        raise RequestError, Native.last_error if der.empty?
        @der = der
        @fields = {}
        self
      end

      # Whether the key's public half verifies the request's signature.
      def verify(key)
        rc = Native.x509_req_verify(to_der, X509.key_spki(key))
        raise RequestError, Native.last_error if rc < 0
        rc == 1
      end

      private

      def change(code, bytes)
        if @der
          der = Native.x509_req_build(@der, record(code, bytes), "", "", "")
          raise RequestError, Native.last_error if der.empty?
          @der = der
        else
          @fields[code] = bytes
        end
      end

      def record(code, bytes) = "#{code}#{[bytes.bytesize].pack("N")}".b + bytes.b

      def field_records
        out = "".b
        @fields.each { |code, bytes| out << record(code, bytes) }
        out
      end

      def field(code)
        out = Native.x509_req_field(@der, code.ord)
        raise RequestError, Native.last_error if out.empty?
        out
      end
    end
  end
end
