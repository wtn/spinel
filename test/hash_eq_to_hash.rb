class Row
  def to_hash = {"a" => 1}
  def ==(o) = (puts "Row#== called"; o == to_hash ? 1 : nil)
  def eql?(o) = (puts "Row#eql? called"; 5)
end

p({"a" => 1} == Row.new)
p({"a" => 2} == Row.new)
p({"a" => 1}.eql?(Row.new))
p({"a" => 1} != Row.new)

class Plain
  def ==(o) = (puts "Plain#== called"; true)
  def eql?(o) = (puts "Plain#eql? called"; true)
end

p({"a" => 1} == Plain.new)
p({"a" => 1}.eql?(Plain.new))
p({"a" => 1} == 1)

mixed = [{"a" => 1}, Row.new, Plain.new, 1]
mixed.each do |x|
  mixed.each do |y|
    puts "#{x.class} #{y.class}: #{x == y} #{x.eql?(y)}" if x.is_a?(Hash)
  end
end
