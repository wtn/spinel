# A `...` forward from to_str into a String builtin of the same name, reached
# by a dynamic send or by calls that pass different counts

class Buf < String
  def squeeze(...)
    to_str.squeeze(...)
  end

  def tr_s(...)
    to_str.tr_s(...)
  end

  def succ(...)
    to_str.succ(...)
  end

  def delete(...)
    to_str.delete(...)
  end

  def each_char(...)
    to_str.each_char(...)
  end

  def sub(...)
    to_str.sub(...)
  end
end

b = Buf.new("a--b  cc")
m = ARGV.empty? ? :squeeze : :upcase
p b.public_send(m)
p b.public_send(m, "-")
p b.public_send(m).class
n = ARGV.empty? ? :tr_s : :upcase
p b.public_send(n, "-", "+")
s = ARGV.empty? ? :succ : :upcase
p Buf.new("az").public_send(s)

p b.delete("-")
p b.delete("-", "a-b")
p b.delete("abc", "^c")

e = ARGV.empty? ? :each_char : :upcase
out = []
Buf.new("xyz").public_send(e) { |ch| out << ch.upcase }
p out
p Buf.new("xy").each_char.to_a

p b.sub("-", "+")
p b.sub("b") { |x| x * 3 }
p b.sub(/c+/) { |x| x.length.to_s }
