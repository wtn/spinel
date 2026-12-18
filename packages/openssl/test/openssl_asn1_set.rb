# OpenSSL::ASN1::Set: encoded with its elements in the order given, and
# decoded, with an OctetString inside.
require "openssl"

set = OpenSSL::ASN1::Set.new([OpenSSL::ASN1::Integer.new(5), OpenSSL::ASN1::Integer.new(2)])
puts set.to_der.unpack1("H*")
p [set.tag, set.tag_class]
p set.map { |node| node.class }
empty = OpenSSL::ASN1::Set.new([])
puts empty.to_der.unpack1("H*")
p OpenSSL::ASN1::Set([OpenSSL::ASN1::Integer.new(1)]).class
p OpenSSL::ASN1::Set.ancestors.include?(OpenSSL::ASN1::Constructive)
p OpenSSL::ASN1::SET

decoded = OpenSSL::ASN1.decode(set.to_der)
p decoded.class
p [decoded.tag, decoded.tag_class]
p decoded.value.map { |node| node.value.to_i }
puts decoded.to_der.unpack1("H*")
p OpenSSL::ASN1.decode(empty.to_der).value

octets = OpenSSL::ASN1.decode(OpenSSL::ASN1::OctetString.new("ab").to_der)
p octets.class
p octets.value
p [octets.tag, octets.tag_class]

nested = OpenSSL::ASN1::Sequence.new([
  OpenSSL::ASN1::ObjectId.new("extReq"),
  OpenSSL::ASN1::Set.new([OpenSSL::ASN1::Sequence.new([OpenSSL::ASN1::OctetString.new("\x00\x01".b)])]),
])
tree = OpenSSL::ASN1.decode(nested.to_der)
p tree.value.map(&:class)
p tree.value[1].value[0].value[0].value.bytes
puts tree.to_der == nested.to_der
