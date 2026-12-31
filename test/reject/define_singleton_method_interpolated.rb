# spinel: reject-unsupported: Object#define_singleton_method is not supported by AOT compilation
# define_singleton_method in an interpolation, in a loop, on a constant's object.
FIXED = Object.new
[1, 2].each do |n|
  puts "#{FIXED.define_singleton_method(:two) { n }}"
end
p FIXED.two
