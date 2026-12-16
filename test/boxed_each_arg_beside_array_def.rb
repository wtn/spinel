# A boxed Hash or Range takes each(1) as the builtin does, a program's
# each on Array notwithstanding.
module M
  def each(*a) = a.size
end
Array.prepend M

def try
  yield
rescue ArgumentError => e
  e.message
end

h = [{a: 1}, [1]][ARGV.size]
p try { h.each(1) }
p try { h.each(1) { } }
r = [1..2, [1]][ARGV.size]
p try { r.each(1) }
y = [[7], 5][ARGV.size]
p try { y.each(1) }
