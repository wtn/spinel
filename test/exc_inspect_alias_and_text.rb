class Plain < StandardError
  alias inspect message
end
begin; raise Plain, "m1"; rescue => e; p e; end
p Plain.new("n")

class Text < StandardError
  alias_method :inspect, :to_s
  alias shout message
end
begin; raise Text, "m2"; rescue => e; p e; p e.shout; end
p [Text.new("t")]

class Num < StandardError
  def inspect = 5
end
class Gone < StandardError
  def inspect = nil
end
class Sym < StandardError
  def inspect = :s
end
[Num, Gone, Sym].each do |k|
  begin
    raise k
  rescue => e
    p e
  end
end

class Holder
  def initialize(e) = @e = e
end
puts Holder.new(RuntimeError.new("boom")).inspect.sub(/0x\h+/, "X")
