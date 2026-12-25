# Nested windows preserve the size and pull groups from an endless source.
p (1..).each_slice(2).each_slice(2).size
p (1..).each_cons(2).each_slice(3).size
p (1..).each_slice(2).each_cons(2).each_slice(2).size
p (1..).each_slice(2).each_cons(2).first(2)
p [1, 2, 3].each_slice(2).each_slice(2).size

unknown = Enumerator.new { |y| y << 1 }
p unknown.each_slice(2).each_cons(2).size
