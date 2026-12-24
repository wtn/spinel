# a rescued exception, typed as the base Exception, prints by its class's own #inspect
class Sub < StandardError; def inspect = "I-Sub"; end
class Sub2 < Sub; end
module Shows
  def inspect = "I-Shows"
end
class Mixed < StandardError; include Shows; end
class Keyed < KeyError; def inspect = "I-Keyed:" + message; end
class Plain < StandardError; end

begin; raise Sub, "m"; rescue => e; p e; puts e.inspect, "#{e.inspect}"; p [e]; end
begin; raise Sub2; rescue Sub => e; p e; p({ k: e }); end
begin; raise Mixed; rescue => e; p e; puts e.inspect; end
begin; raise Keyed, "k"; rescue => e; p e; p [e]; end
begin; raise Plain, "q"; rescue => e; p e; p [e]; end
begin; raise ArgumentError, "a"; rescue => e; p e; end
def show(v) = v.inspect
begin; raise Sub, "b"; rescue => e; p show(e), show(1); end
pp Sub.new("n"), Sub2.new

# a super in the exception class's #inspect is Exception#inspect
class Wrapped < StandardError; def inspect = "I(" + super + ")"; end
class Wrapped2 < Wrapped; def inspect = "#{super}!"; end
begin; raise Wrapped, "m"; rescue => e; p e; puts e.inspect; end
p Wrapped.new("n"), [Wrapped.new("o")]
begin; raise Wrapped2; rescue => e; p e; end
p Wrapped2.new("w")
