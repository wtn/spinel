# A computed send that forwards the method's own block parameter, with a block
# (names only the builtin classes define) and without one (Kernel's private
# functions are no public_send target)
class Object; def try(*args, &block) = public_send(*args, &block); end

p [3, 1, 2].try(:each_slice, 2) { |s| s }
p [3, 1, 2].try(:each_slice, 2).to_a
p [3, 1, 2].try(:each_slice, 2) { |s| p s }
p [3, 1, 2].try(:each_with_index) { |x, i| p [x, i] }
p [3, 1, 2].try(:each_cons, 2) { |x| p x }
p (1..3).try(:each_slice, 2) { |s| p s }
p 5.try(:to_s), [2, 1].try(:sort)

begin; p 5.try(:puts, 1); rescue NoMethodError => e; puts e.message; end
begin; p "s".try(:print, "x"); rescue NoMethodError => e; puts e.message; end
begin; p [1].try(:exit); rescue NoMethodError => e; puts e.message; end
puts "end"
