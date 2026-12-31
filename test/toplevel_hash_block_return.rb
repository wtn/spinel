# A `return` in the default block of a Hash made at the top level ends the script
h = Hash.new { |hash, k| return if k > 2; hash[k] = k * 2 }
def read(h, k)
  h[k]
ensure
  puts "read #{k}"
end
p read(h, 1)
p h.fetch(9, :none)
at_exit { p h }
[2, 3, 4].each { |k| p read(h, k) }
puts "not printed"
