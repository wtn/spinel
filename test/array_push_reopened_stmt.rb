# Array#push, #append and #<< reopened by the program, called as
# statements: the program's method runs, with its block
$log = []
class Array
  def push(*v, &b)
    $log.concat([[:push, v.size, b ? :blk : :noblk]])
    concat(b ? v.map(&b) : v)
  end
  def append(*v) = ($log.concat([[:append, v]]); concat(v))
  def <<(v) = ($log.concat([:shl]); concat([v]))
  def insert(i, *v) = ($log.concat([:insert]); concat(v))
  def unshift(*v) = ($log.concat([:unshift]); concat(v))
end
a = [1]
r = [3, 4]
a.push(2); a.push(*r); a.push(*r) { |v| v * 10 }
a.append(5)
a << 6
a.insert(0, 9)
a.unshift(0)
p a, $log
s = ["a"]
s.push("b")
s << "c"
p s, $log.size
