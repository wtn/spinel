# gsub! and sub! with a block on a frozen String, where the pattern is only known at run time
def none = [nil, "b"][ARGV.size]
def some = ["b", nil][ARGV.size]
def try
  p yield
rescue StandardError => e
  puts "#{e.class}: #{e.message}"
end

try { "abcb".gsub!(none) { "z" } }
try { "abcb".sub!(none) { "z" } }
try { "abcb".gsub!(some) { "z" } }
try { "abcb".sub!(some) { "z" } }
try { "abcb".gsub!("b") { "z" } }
try { "abcb".sub!(/b/) { "z" } }

[1].each do |i|
  begin
    +"abcb".gsub!(none) { "z" }
  rescue => e
    puts e.class
  end
end

# the same calls on a String that may change
try { (+"abcb").gsub!(some) { |m| m.upcase } }
try { (+"abcb").sub!(some) { |m| m.upcase } }
try { "abcb".dup.gsub!(some) { |m| m } }
try { "xyz".dup.gsub!(some) { |m| m } }
try { "abcb".dup.gsub!(none) { "z" } }
s = "abcb".dup
try { s.gsub!(some) { "#{s.size}" } }
p s
