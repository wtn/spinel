# An Integer or Float that may be nil compares with ===, in a `when`, in a pin
# and with a Range as nil does, and with a big Integer on either side.
def pick(flag, list) = flag ? list[1] : nil
def label(x, z) = case x; when z then 1; else 2; end
def pinned(x, z)
  case x
  in ^z then 1
  else 2
  end
end

big = 2**71
[false, true].each do |flag|
  z = pick(flag, [3, 4])
  f = pick(flag, [3.5, 4.0])
  p [z === 3, z === 4, 3 === z, 4 === z, z === 4.0, 4.0 === z, z === nil, z === :a, z === f, f === z, z === z]
  p [f === 4, f === 4.0, 4.0 === f, 4 === f, f === nil, f === f]
  p [label(3, z), label(4, z), label(4, f), label(z, f), label(z, z), label(big, z), label(big, f)]
  p [pinned(3, z), pinned(4, z), pinned(4, f), pinned(z, f), pinned(big, z)]
  p [z == big, big == z, z != big, big != f, z <=> big, big <=> z, f <=> big, big <=> f, f.eql?(big), big === z, z === big]
  p [(3..4) === z, (3..4).include?(z), (..5).cover?(z), (3.5..4.5) === z, (3..4).member?(f), (3.5..4.5).include?(f)]
  p [(nil..nil) === z, (nil..nil).cover?(z)]
  puts(z === 4 ? "four" : "no")
end

z = [3, 4].find { |v| v > 5 }
p z === 3, (case 3 when z then 1 else 2 end)
p (1..5).include?(z)
