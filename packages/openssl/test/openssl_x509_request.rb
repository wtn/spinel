# OpenSSL::X509::Request with an extReq attribute, built as acme-client's
# CertificateRequest builds one: public_key=, subject=, version=,
# add_attribute, sign. An RSA signature is the same each time, so the DER
# of the RSA request is compared whole; the EC request is verified.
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

def build_request(key, names)
  OpenSSL::X509::Request.new.tap do |csr|
    csr.public_key = key
    csr.subject = OpenSSL::X509::Name.new([["CN", names.first, OpenSSL::ASN1::UTF8STRING]])
    csr.version = 0
    extension = OpenSSL::X509::ExtensionFactory.new.create_extension(
      "subjectAltName", names.map { |name| "DNS:#{name}" }.join(", "), false
    )
    csr.add_attribute(
      OpenSSL::X509::Attribute.new(
        "extReq",
        OpenSSL::ASN1::Set.new([OpenSSL::ASN1::Sequence.new([extension])])
      )
    )
    csr.sign key, OpenSSL::Digest::SHA256.new
  end
end

csr = build_request(RSA_KEY, ["example.com", "www.example.com"])
puts csr.class
puts OpenSSL::Digest::SHA256.hexdigest(csr.to_der)
pem = csr.to_pem
puts pem.lines.first, pem.lines.last
p pem == csr.to_s
p csr.version
puts csr.subject
puts csr.signature_algorithm
p csr.public_key.class
p csr.verify(RSA_KEY)
p csr.verify(RSA_KEY.public_key)
attrs = csr.attributes
p attrs.length
p attrs[0].class
puts attrs[0].oid
puts attrs[0].to_der.unpack1("H*")

# Read back from PEM and from DER.
again = OpenSSL::X509::Request.new(pem)
p again.to_der == csr.to_der
p OpenSSL::X509::Request.new(csr.to_der).to_pem == pem
p again.version
puts again.subject
p again.attributes.map(&:oid)
p again.verify(RSA_KEY)

# An EC request: the signature differs each time.
ec = build_request(EC_KEY, ["ec.example"])
p ec.verify(EC_KEY)
puts ec.signature_algorithm
p ec.public_key.class
puts ec.subject
p OpenSSL::X509::Request.new(ec.to_pem).verify(EC_KEY)

# A digest by name, and signing again after a change.
ec.subject = OpenSSL::X509::Name.new([["CN", "other.example"]])
p ec.verify(EC_KEY)
p ec.sign(EC_KEY, "SHA384").equal?(ec)
p ec.verify(EC_KEY)
puts ec.signature_algorithm
puts ec.subject

# A request that is not signed.
req = OpenSSL::X509::Request.new
puts req.subject.to_s.empty?
p req.attributes
try("unsigned to_der") { req.to_der }
try("unsigned signature_algorithm") { req.signature_algorithm }
try("unsigned public_key") { req.public_key }
attr = OpenSSL::X509::Attribute.new("challengePassword", OpenSSL::ASN1::Set.new([]))
p req.add_attribute(attr).equal?(attr)
p req.attributes.map(&:oid)
req.attributes = []
p req.attributes

# Arguments of another kind.
try("junk data") { OpenSSL::X509::Request.new("junk") }
try("public key to sign") { build_request(RSA_KEY, ["a.example"]).sign(RSA_KEY.public_key, "SHA256") }
try("subject= String") { req.subject = "CN=x" }
try("version= -1") { req.version = -1 }
try("add_attribute String") { req.add_attribute("x") }
try("verify String") { csr.verify("x") }
