# OpenSSL::Cipher#auth_tag and #auth_tag= on the wrong side, a wrong type or a failed check
require "openssl"
def t(l)
  r = yield
  puts "#{l}: #{r.is_a?(String) ? r.unpack1("H*") : r.inspect}"
rescue Exception => e
  puts "#{l}: #{e.class} #{e.message}"
end
key = "k" * 32; iv = "i" * 12
c = OpenSSL::Cipher.new("aes-256-gcm").encrypt
c.key = key; c.iv = iv; c.auth_data = "ad"
ct = c.update("hello cookie") + c.final
mk = -> { d = OpenSSL::Cipher.new("aes-256-gcm").decrypt; d.key = key; d.iv = iv; d.auth_data = "ad"; d }
t(:missing_tag) { d = mk.(); d.update(ct); d.final }
t(:nil_t) { d = mk.(); d.auth_tag = nil }
t(:true_t) { d = mk.(); d.auth_tag = true }
t(:false_t) { d = mk.(); d.auth_tag = false }
t(:sym_t) { d = mk.(); d.auth_tag = :a }
t(:enc_set) { e = OpenSSL::Cipher.new("aes-256-gcm").encrypt; e.key = key; e.iv = iv; e.auth_tag = "x" * 16 }
t(:enc_set_nil) { e = OpenSSL::Cipher.new("aes-256-gcm").encrypt; e.auth_tag = nil }
t(:enc_set_empty) { e = OpenSSL::Cipher.new("aes-256-gcm").encrypt; e.auth_tag = "" }
t(:dec_get_before) { d = mk.(); d.auth_tag }
t(:dec_get_final) { d = mk.(); d.auth_tag = c.auth_tag; d.update(ct); d.final; d.auth_tag }
t(:dec_get_len) { d = mk.(); d.auth_tag = c.auth_tag; d.update(ct); d.final; d.auth_tag(4) }
t(:dec_get_set_only) { d = mk.(); d.auth_tag = c.auth_tag; d.auth_tag }
t(:enc_get_before) { e = OpenSSL::Cipher.new("aes-256-gcm").encrypt; e.auth_tag }
t(:bad) { d = mk.(); d.auth_tag = "x" * 16; d.update(ct); d.final }

c2 = OpenSSL::Cipher.new("aes-256-gcm")
t(:fresh_set) { c2.auth_tag = "x" * 16 }
t(:fresh_get) { c2.auth_tag }
