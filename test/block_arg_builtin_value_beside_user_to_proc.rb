# A typed builtin value as a `&` argument, in a program whose only to_proc
# is a plain class's own: an Integer, a String or an Array has no to_proc,
# so the call raises TypeError as it does in a program with none; nil
# passes no block, and the class's own object converts.
class ToP
  def to_proc = proc { |a, b| b <=> a }
end

xs = [3, 1, 2]
p xs.sort(&ToP.new)
begin; p xs.sort(&[1][0]); rescue TypeError => e; p e.message; end
begin; p xs.max(2, &[1][0]); rescue TypeError => e; p e.message; end
begin; p xs.map(&"s"); rescue TypeError => e; p e.message; end
begin; p xs.each(&[1]); rescue TypeError => e; p e.message; end
begin; p xs.select(&1.5); rescue TypeError => e; p e.message; end
n = ARGV.size > 0 ? 1 : nil
p xs.sort(&n)
p xs.min(&ToP.new)
