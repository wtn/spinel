# Hash#== and Hash#eql? with an object that has to_hash
class Row
  def to_hash = {"a" => 1}
  def ==(o) = (puts "Row#== called"; o == to_hash ? 1 : nil)
  def eql?(o) = (puts "Row#eql? called"; 5)
end

p({"a" => 1} == Row.new)
p({"a" => 2} == Row.new)
p({"a" => 1}.eql?(Row.new))

class Plain
  def ==(o) = (puts "Plain#== called"; true)
  def eql?(o) = (puts "Plain#eql? called"; true)
end

p({"a" => 1} == Plain.new)
p({"a" => 1}.eql?(Plain.new))
p({"a" => 1} == 1)
p({"a" => 1} == nil)

class NilHash
  def to_hash = nil
  def ==(o) = true
end

p({} == NilHash.new)

class Ary
  def to_ary = [1]
  def ==(o) = (puts "Ary#== called"; o == to_ary ? 1 : nil)
end

p([1] == Ary.new)
p([2] == Ary.new)
p([1].eql?(Ary.new))
