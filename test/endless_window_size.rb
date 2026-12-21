# The size of a window of a window over an endless Range, and a blockless
# collector over an endless Range.
p (1..).each_slice(2).each_slice(2).size
p (1..).each_cons(2).each_slice(3).size
p (1..).each_slice(2).each_cons(2).each_slice(2).size
p [1, 2, 3].each_slice(2).each_slice(2).size
p (1..).map.size, (1..).select.size, (1..).reject.size
p (1..).map.inspect
