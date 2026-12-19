class T < String
  alias_method :ix, :index
  alias_method :sl, :slice
end
class R < Array
  alias_method :fe, :fetch
end
t = T.new("abcabc")
r = R.new
r.push(1, 2, 3)
x = [t, 1][ARGV.size]
y = [r, "s"][ARGV.size]
p x.ix("b")
p x.ix("b", 2)
p x.ix(/c/)
p x.sl(1, 2)
p x.sl(1..2)
p y.fe(1)
p y.fe(9, 0)
p y.fe(9) { |i| i * 2 }
p t.ix("b", 2)
p r.fe(9, 0)

def try
  yield
rescue ArgumentError, IndexError => e
  puts "#{e.class}: #{e.message}"
end
try { y.fe }
try { y.fe(1, 2, 3) }
try { x.ix }
try { x.ix("b", 1, 2) }

def fetch_via(a, &b) = a.fetch(9, &b)
pr = proc { |i| i.to_s }
p fetch_via([1], &pr)
p fetch_via(["a"], &pr)
try { fetch_via([1]) }
