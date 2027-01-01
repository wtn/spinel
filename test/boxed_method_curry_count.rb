# curry with a count on a Method read out of a container, and a written {} given to a callable of no known target.
def pair(a, b = 2) = [a, b]
def rest(a, *b) = [a, b]
def keys(a, k: 1) = [a, k]

h = { pair: method(:pair), rest: method(:rest), keys: method(:keys), proc: method(:pair).to_proc, add: 1.method(:+) }
p h[:pair].curry(1)["s"], h[:pair].curry(2)["s"][:t], h[:pair].curry(nil)[[]]
p h[:rest].curry(3)[1]["x"][nil], h[:proc].curry(2)[3][4], h[:add].curry(1)[4]
h.each do |name, callable|
  puts "#{name}: #{[0, 1, 2, 3].map { |n| callable.curry(n) ? "ok" : nil rescue $!.message }.join(", ")}"
end
begin
  [1, "x"][ARGV.size].curry(2)
rescue NoMethodError => e
  puts e.message
end

def store(t) = (t[:z] = 1; t)
def wrap(o) = [o, 1]
p store({ b: 2 }), wrap(1.5)
calls = { store: method(:store), wrap: method(:wrap), block: ->(t) { t[3] = 4; t } }
p calls[:store].call({}), calls[:block].call({}), store({ c: 3 })
@held = method(:wrap)
p @held.call(({})), @held.call(([])), calls[:wrap].call(({}))
