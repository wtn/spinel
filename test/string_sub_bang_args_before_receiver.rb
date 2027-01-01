# sub! and gsub! run their arguments, then raise for a receiver that is nil or frozen
class K
  attr_accessor :s
end
def hash = (print "hash "; { "b" => "x" })
def text = (print "text "; "z")
def pat = (print "pat "; "b")
def boom = (print "boom "; raise("boom"))
def maybe(i) = [nil, "abc", :sym][i]
def try
  p yield
rescue StandardError => e
  puts "#{e.class}: #{e.message}"
end

# an element of an Array of mixed kinds
a = [nil, "abc", :sym]
3.times do |i|
  try { a[i].sub!(/#{pat}/, text) }
  try { a[i].sub!(/#{pat}/, hash) }
  try { a[i].gsub!(/#{pat}/, text) }
  try { a[i].gsub!(/#{pat}/, hash) }
  try { a[i].gsub!("b", boom) }
  try { a[i].sub!(/#{pat}/) { "q" } }
end
try { maybe(0).gsub!(/#{pat}/, text) }

# an attribute
k = K.new
k.s = "abc" if ARGV.size > 3
try { k.s.sub!(/#{pat}/) { "q" } }
try { k.s.gsub!(/#{pat}/) { "q" } }
try { k.s.gsub!(pat) { "q" } }
try { k.s.sub!(pat) { "q" } }
try { k.s.sub!(/#{pat}/, text) }
k.s = "abc".dup
try { k.s.sub!(/#{pat}/) { |m| m + k.s } }
try { k.s.gsub!(/#{pat}/) { "q" } }
p k.s

# a String no variable holds
try { (ARGV.empty? ? nil : "abc").gsub!(/#{pat}/) { "q" } }
try { (ARGV.empty? ? "abc".dup : nil).sub!(/#{pat}/) { "q" } }
try { "abc".dup.gsub!(/#{pat}/, text) }

# the receiver a later argument changes
b = ["abcb".dup, nil, 1]
try { b[0].gsub!(/b/, (b[0] << "b"; "z")) }
try { b[0].sub!("z", (b[0] = "other"; "y")) }
p b
