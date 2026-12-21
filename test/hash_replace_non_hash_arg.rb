# Hash#replace with an argument that is no Hash raises TypeError, whether the
# argument is typed, held boxed (an Integer counter), or a poly block value
def try
  p yield
rescue TypeError => e
  puts "TypeError: #{e.message}"
end

h = { a: 1 }
x = 0
try { h.replace(x += 1) }
try { h.replace(x) }
try { h.replace(1) }
try { h.replace("s") }
try { h.replace(nil) }
try { h.replace([1]) }
[nil, "x", 5, [1], 1.5, :s].each { |v| try { { a: 1 }.replace(v) } }
[nil, "x", 5].each { |v| try { h.replace(v) } }
p h
src = [{ b: 2 }, { "k" => 3 }, { 1 => [4] }]
src.each { |v| try { h.replace(v) } }
p h
