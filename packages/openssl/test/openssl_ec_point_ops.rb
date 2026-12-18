# EC::Point#infinity?, #add, #==, #mul with a second scalar, and EC#to_der.
require "openssl"
def try(label)
  r = yield
  puts "#{label}: #{r.inspect}"
rescue Exception => e
  puts "#{label}: #{e.class}: #{e.message}"
end

%w[prime256v1 secp384r1 secp256k1].each do |curve|
  g = OpenSSL::PKey::EC::Group.new(curve)
  gen = g.generator
  inf = OpenSSL::PKey::EC::Point.new(g)
  twice = gen.mul(2)
  try("#{curve} infinity?") { [inf.infinity?, gen.infinity?, gen.mul(0).infinity?, gen.mul(g.order.to_i).infinity?] }
  try("#{curve} add") { [gen.add(gen) == twice, gen.add(twice) == gen.mul(3), gen.add(gen).class] }
  try("#{curve} add infinity") { [gen.add(inf) == gen, inf.add(gen) == gen, inf.add(inf).infinity?] }
  try("#{curve} add negation") { gen.add(gen.mul(g.order.to_i - 1)).infinity? }
  try("#{curve} ==") { [gen == gen.mul(1), gen == twice, inf == inf, inf == gen, gen.eql?(gen.mul(1)), gen != twice] }
  try("#{curve} add octets") { gen.add(gen).to_octet_string(:compressed) == twice.to_octet_string(:compressed) }
  try("#{curve} mul two") { [gen.mul(1, 2) == gen.mul(3), gen.mul(2, 3) == twice.add(gen.mul(3)), gen.mul(0, 0).infinity?] }
  try("#{curve} mul negative") { [gen.mul(-1) == gen.mul(g.order.to_i - 1), gen.mul(-5, 2) == gen.mul(g.order.to_i - 3)] }
  try("#{curve} mul bn") { gen.mul(OpenSSL::BN.new(2), OpenSSL::BN.new(3)) == gen.mul(5) }
  try("#{curve} mul big") { gen.mul(2**300) == gen.mul(2**300 % g.order.to_i) }
  try("#{curve} mul infinity") { inf.mul(5).infinity? }
end

g = OpenSSL::PKey::EC::Group.new("prime256v1")
gen = g.generator
other = OpenSSL::PKey::EC::Group.new("prime192v1").generator
try("add other curve") { gen.add(other) }
try("== other curve") { gen == other }
try("add nil") { gen.add(nil) }
try("add integer") { gen.add(1) }
try("add two") { gen.add(gen, gen) }
try("== integer") { gen == 1 }
try("== nil") { gen == nil }
try("infinity? argument") { gen.infinity?(1) }
try("mul none") { gen.mul }
try("mul array") { gen.mul([1]) }
try("mul three") { gen.mul(1, 2, 3) }
try("mul string") { gen.mul("3") }
try("mul float") { gen.mul(2.0) }
try("mul nil second") { gen.mul(3, nil) == gen.mul(3) }

# SEC1 ECPrivateKey DER of fixed keys; to_der gives the same bytes.
p256 = ["307702010104203de4427e57167b8bcdf300feaab805e230ce31c7a4b9cfea1715f4343591c612a00a06082a8648ce3d030107a14403420004fa5150e20a7fd457adac571411d9a5af42500364fcb57b53f2c4d3274ec1507568b8690b345c6b872abb7c14c800e271befdc5973907dd37611cf0b5025ca714"].pack("H*")
p384 = ["3081a402010104302a5f21f4eb4abcdfccba0b7d1b3a8b23db11d6edaa58a9db3086d1d9d6d0123da36547e2ca195478efb9e2440afe8b36a00706052b81040022a16403620004a251dda3c60e9b5e35d19595f52f697280675ad7564fe435bd4b666bc305cef3d087a62d47dcaba8b3ac6c0948a7607a1214e14c4d26ab8b566b04f6a785020b3d86ae034492bf1507a95bce327dba8fa9d57385ef06d39a400c285dff653fff"].pack("H*")
[p256, p384].each do |der|
  key = OpenSSL::PKey.read(der)
  p [key.private?, key.to_der == der, key.to_der.encoding, key.to_der.unpack1("H*") == der.unpack1("H*")]
  p [key.to_der == key.private_to_der, key.public_to_der.bytesize]
  pub = OpenSSL::PKey.read(key.public_to_der)
  p [pub.private?, pub.to_der == key.public_to_der, pub.public_to_der == key.public_to_der]
  p OpenSSL::PKey::EC.new(key.to_der).public_key == key.public_key
end
try("to_der argument") { OpenSSL::PKey.read(p256).to_der(1) }
