# spinel: reject-unsupported: Object#define_singleton_method is not supported by AOT compilation
# define_singleton_method as the value of an arm of a conditional, in a loop, on a constant's object.
FIXED = Object.new
[1, 2].each do |n|
  made = if n < 3 then FIXED.define_singleton_method(:four) { n } else 4 end
  p made
end
p FIXED.four
