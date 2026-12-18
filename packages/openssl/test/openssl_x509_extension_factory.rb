# OpenSSL::X509::ExtensionFactory#create_extension, OpenSSL::X509::Extension,
# OpenSSL::X509::Attribute and Certificate#add_extension, the last as
# acme-client's SelfSignCertificate builds a certificate. The key and the
# times are fixed and an RSA signature is the same each time, so the DER of
# the certificate is compared whole.
require "openssl"

# Fixed test keys, made for this test.
RSA_KEY = OpenSSL::PKey.read(<<~PEM)
  -----BEGIN RSA PRIVATE KEY-----
  MIIEowIBAAKCAQEAy8EnoByyqMw40UNpUgLX/uBDKTANIRxJxwhr1qZuzE9+yL5U
  mY5Wzx5zzBNyUE7JFin/vvDFI223V6lzLPBH3Lj8TCV3vyApPQXDCYpdfJ4QJF03
  7bQukuToTLkBF9nmQ3RmJzzVgouJykBvx/irFCxj+HF6eMJSjVjt6lruvUKfddHS
  +rNaDLfQq3lmbqCyOAbyzDfdSev0kfAUetMRkEUwsxJWzIqgURH/KCzDhX6YR0Up
  xBq+IqBwCp1xZWtnzxDdFs3j7HW6VkOXmlYBytdRs5kqt2rWDIDtDNKfCtvAGVCY
  l7ieaF11pi4dokYp4dgDd2gSf3A8XsptRm5FrQIDAQABAoIBABJ/oNdag6XrlKT7
  F87IT0/mkHJm2GpPJSuayh+c0KZf+UTEcu3WDG+VdjHq+g/sdzk56uws89j5lxGw
  YrKLxhp1+QH4zNxfUR8nLMPq+f3cY97JT9CW8TuI6MY+baj6sXsiUDvzu/a0MHha
  TUu8edvFA/aEZvgbvF702fTS+KXaAvOiFq5iTCuSkxixlhl22bFTfL13AnGQqSAW
  aEnAcRvW43GiE3D8w2VGTR1IH7I6dKHSWIH8203KkOskw2bnvckbXyprp0W7vY+T
  2k4TIuSSMlPcCmBDj4rphbUhfDta1efHD/5u7wHpqGHfcn+MI0plOn7lgCcENuuv
  PI3Ey0kCgYEA+y7NeDdoWOH3p5UYF6B1nBLMFhSQ2gGPMxZp1+LaKliZB2QK4Aas
  aPL+5ciNbc7bP7mEbfT/c/lkx/HH5rDHmPKZDfjlMoVEqc9SseYgVfz3mOmR0pmm
  iWxSZjgvArjdRtzsF1R4c7I0z+f4Pi0n2eso3rLQKP5zXu6M+ZxkWl8CgYEAz6l/
  /tc27lPZxlVA6zMmj+YwtJOxr+AFjpgzAoC1DvXuG1iZ9ir37crxAaQ8w9fCzagK
  zxHouPdUUpNMLo9Usq+sB6kweOT0K9WdxxK3kMwFHXc7ewomZ7YUKyiotwu7IL/s
  C08r+BPWzQCQCapbMzMnv3sxS3435fY2usjfc3MCgYEAiz/LENZGtt+u1+zDynVe
  PgP9uE/2baVnqb7HNrPAlrE/ROWlUcThV90+ikzAexuuWImUbRDhfX3I7T+QvsdK
  H/R9/Uz6YyOWiT0ybwVQ79qpuM/j04jy1kSC+cAz76JkqaBYEib2D82/kXLcIDwQ
  V7MSmUMwO0m00/ATn12gFKkCgYAt0+tCUz51JB4YTfIwta4Z7aPsBfgdpyOyz1Xa
  hIrwjUeJ02jO0ba7TKEZSqR6V+BOwHn6LqqcP0DlpEoYsFrxwCEH48eltmlITzEt
  oKzQEKZEVW7T/W5yTtVunN923ejjFlfCOyup6L7rqOcgqu7LgsuPz2EWlvlBD7AO
  Uow1jwKBgAp7tqxOBSZo6iBtteUEW7JZpJnqUoEqLJkTWJq2yEmMFK6tnge38EH3
  Y5GVrA54itfVYaCG7/SqwtrCrn71jBQvuuf4uu/TBpFGm3+ain46ZoU0FVr9a3Yt
  QxP88bUrpGT2otVDGmCAc04HrG2FoZ8iy1jNtIGF34dwmaj27HJ7
  -----END RSA PRIVATE KEY-----
PEM
EC_KEY = OpenSSL::PKey.read(<<~PEM)
  -----BEGIN EC PRIVATE KEY-----
  MHcCAQEEID3pjWuXjmTSBwVPB3GJjvzZljut+3ZcqZHW4g5r6e5boAoGCCqGSM49
  AwEHoUQDQgAE3X2V2yRdTzxxKR1760WaRdog835HBWnwwAdzYZMGHltvOFEdKEcM
  lxsxyNh/tx1gtdKznot2YQKdydrQXDzhYA==
  -----END EC PRIVATE KEY-----
PEM

def try(label)
  r = yield
  puts "#{label}: #{r.inspect}"
rescue => e
  puts "#{label}: #{e.class}"
end

def show(ext)
  puts "#{ext.oid} | #{ext.value} | #{ext.critical?} | #{ext.to_der.unpack1("H*")}"
end

ef = OpenSSL::X509::ExtensionFactory.new
p [ef.issuer_certificate, ef.subject_certificate, ef.subject_request, ef.crl]
san = ef.create_extension("subjectAltName", "DNS:example.com, DNS:www.example.com", false)
p san.class
show(san)
p san.to_a
puts san.to_s
p san.to_h
show(ef.create_extension("subjectAltName", "DNS: a.example,DNS: b.example"))
show(ef.create_extension("subjectAltName", "DNS:a.example", true))
show(ef.create_extension("basicConstraints", "CA:TRUE,pathlen:0", true))
show(ef.create_extension("basicConstraints", "critical,CA:FALSE"))
show(ef.create_extension("keyUsage", "digitalSignature,keyEncipherment", true))
show(ef.create_extension(["keyUsage", "keyCertSign", true]))
show(ef.create_extension("keyUsage = critical, cRLSign"))
show(ef.create_extension({ "oid" => "basicConstraints", "value" => "CA:TRUE", "critical" => true }))
show(ef.create_ext("extendedKeyUsage", "serverAuth,clientAuth"))
try("unknown name") { ef.create_extension("noSuchExt", "x") }
try("value it cannot read") { ef.create_extension("subjectAltName", "bogus") }
try("subjectKeyIdentifier, no certificate") { ef.create_extension("subjectKeyIdentifier", "hash") }
try("authorityKeyIdentifier, no certificate") { ef.create_extension("authorityKeyIdentifier", "keyid:always") }

# Extension.new: a DER, or an OID with the bytes of the value.
copy = OpenSSL::X509::Extension.new(san.to_der)
p copy == san
p copy.to_der == san.to_der
made = OpenSSL::X509::Extension.new("subjectAltName", san.value_der, false)
p made == san
show(OpenSSL::X509::Extension.new("subjectAltName", san.value_der, true))
try("Extension.new junk") { OpenSSL::X509::Extension.new("junk") }

# In a Sequence, an extension is its DER.
puts OpenSSL::ASN1::Sequence.new([san]).to_der.unpack1("H*")

# Attribute.
attr = OpenSSL::X509::Attribute.new("extReq", OpenSSL::ASN1::Set.new([OpenSSL::ASN1::Sequence.new([san])]))
puts attr.oid
puts attr.to_der.unpack1("H*")
value = attr.value
p value.class
p value.value.map(&:class)
puts value.to_der.unpack1("H*")
parsed = OpenSSL::X509::Attribute.new(attr.to_der)
puts parsed.oid
p parsed == attr
puts OpenSSL::X509::Attribute.new("1.2.3.4", OpenSSL::ASN1::Set.new([])).oid
try("Attribute, a Sequence") { OpenSSL::X509::Attribute.new("extReq", OpenSSL::ASN1::Sequence.new([san])) }
try("Attribute, a String") { OpenSSL::X509::Attribute.new("extReq", "x") }
try("Attribute, unknown name") { OpenSSL::X509::Attribute.new("nopeOid", OpenSSL::ASN1::Set.new([])) }

# A self-signed certificate with a subjectAltName, as acme-client builds it.
certificate = OpenSSL::X509::Certificate.new
certificate.not_before = Time.at(1_800_000_000)
certificate.not_after = Time.at(1_900_000_000)
certificate.public_key = RSA_KEY
certificate.version = 2
certificate.serial = 1
p certificate.extensions
factory = OpenSSL::X509::ExtensionFactory.new
factory.subject_certificate = certificate
factory.issuer_certificate = certificate
p factory.subject_certificate.equal?(certificate)
names = ["a.example", "b.example"]
entry = names.map { |d| "DNS: #{d}" }.join(",")
extension = factory.create_extension("subjectAltName", entry)
p certificate.add_extension(extension).equal?(extension)
p certificate.sign(RSA_KEY, OpenSSL::Digest::SHA256.new).equal?(certificate)
puts OpenSSL::Digest::SHA256.hexdigest(certificate.to_der)
p certificate.verify(RSA_KEY)
certificate.extensions.each { |e| show(e) }

# The key identifiers read the factory's certificates.
ca = OpenSSL::X509::Certificate.new
ca.not_before = Time.at(1_800_000_000)
ca.not_after = Time.at(1_900_000_000)
ca.public_key = RSA_KEY
ca.subject = OpenSSL::X509::Name.new([["CN", "Test CA"]])
ca.issuer = ca.subject
ca.version = 2
ca.serial = 2
factory = OpenSSL::X509::ExtensionFactory.new(ca, ca)
try("authorityKeyIdentifier before subjectKeyIdentifier") { factory.create_extension("authorityKeyIdentifier", "keyid:always") }
skid = factory.create_extension("subjectKeyIdentifier", "hash")
ca.add_extension(skid)
akid = factory.create_extension("authorityKeyIdentifier", "keyid:always")
ca.add_extension(akid)
ca.add_extension(factory.create_extension("basicConstraints", "CA:TRUE", true))
ca.add_extension(factory.create_extension("keyUsage", "keyCertSign,cRLSign", true))
puts skid.value
p akid.value.include?(skid.value)
p [skid.critical?, akid.critical?]
ca.sign(RSA_KEY, "SHA256")
puts OpenSSL::Digest::SHA256.hexdigest(ca.to_der)
loaded = OpenSSL::X509::Certificate.new(ca.to_pem)
p loaded.extensions.map(&:oid)
p loaded.extensions.map(&:critical?)
p loaded.verify(RSA_KEY)

# An extension added after signing changes the certificate under the old
# signature; extensions= replaces the list.
loaded.add_extension(factory.create_extension("extendedKeyUsage", "serverAuth"))
p loaded.extensions.length
p loaded.verify(RSA_KEY)
loaded.extensions = [factory.create_extension("keyUsage", "digitalSignature")]
p loaded.extensions.map(&:oid)
try("add_extension String") { loaded.add_extension("x") }
try("issuer_certificate= String") { factory.issuer_certificate = "x" }
