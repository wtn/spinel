# A nil that a proc, a Method or a method of the program answers reaches a String, Integer or Float parameter.
def ask(s)
  p [s.respond_to?(:upcase), s.nil?]
  s = "none" if s.nil?
  puts s
end

def count(n)
  p [n.respond_to?(:succ), n.nil?]
  n = 3 if n.nil?
  puts n + 1
end

def ratio(r:)
  p [r.respond_to?(:floor), r.nil?]
  r = 1.5 if r.nil?
  puts r * 2
end

def none = nil
def same(x) = x

class Box
  def same(x) = x
  def self.same(x) = x
end

ask("a")
count(7)
ratio(r: 2.5)

pass = ->(x) { x }
held = method(:same)
maybe = -> { ARGV.empty? ? nil : "arg" }

ask(pass.call(nil))
ask(pass[nil])
ask(held.call(nil))
ask(maybe.call)
ask(-> { ARGV.empty? ? nil : "arg" }.call)
word = pass.yield(nil)
ask(word)

blank = none
count(blank)
count(same(nil))
count((same(nil)))
count(held.call(nil))
count(Box.new.same(nil))
count(Box.same(nil))
got = pass.call(nil)
count(got)

ratio(r: same(nil))
ratio(r: blank)
rate = Box.new.same(nil)
ratio(r: rate)

# a call on the answered nil raises
list = -> { ARGV.empty? ? nil : [1] }
begin
  p list.call.size
rescue NoMethodError => e
  puts e.message
end
rows = list.call
begin
  rows << 2
rescue NoMethodError => e
  puts e.message
end
