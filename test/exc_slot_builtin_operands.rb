# One of two exceptions as the operand of a builtin method that takes a
# String, an Integer or a tag.
class E1 < StandardError; end
def pick(k) = k == 0 ? E1.new("m") : IOError.new("n")
def try
  yield
  puts "no error"
rescue TypeError, ArgumentError => e
  puts "#{e.class}: #{e.message}"
end

[0, 1].each do |i|
  puts "failed: %s" % pick(i)
  puts "%s %d" % [pick(i), 3]
  tag = pick(i)
  p(catch(tag) { throw tag, 5 })
  try { "a" + pick(i) }
  str = +"s"
  try { str << pick(i) }
  try { "abc".include?(pick(i)) }
  try { "abc".start_with?(pick(i)) }
  try { 1 + pick(i) }
  try { 1 < pick(i) }
  p 1 == pick(i)
  p "a" == pick(i)
  try { [1, 2][pick(i)] }
  try { [1] + pick(i) }
  try { [1] * pick(i) }
  try { File.join("a", pick(i)) }
  try { Regexp.new(pick(i)) }
  try { Array.new(pick(i)) }
  n = 1
  try { n += pick(i) }
  s = "a"
  try { s += pick(i) }
end

# a Method of a slot's exception, where an operand keeps the slot boxed
class Named < StandardError; end
def pick_named(k) = k == 0 ? Named.new("one") : IOError.new("io")
2.times do |i|
  x = pick_named(i)
  p x.method(:message).call
  p(x <=> x)
end
