inf = Float::INFINITY
p((1..inf).step(-2) { |v| p v })
p((2.0..inf).step(-1.5) { |v| p v })
p((1...inf).step(-2) { |v| p v })
a = []; (1..inf).step(2) { |v| a << v; break if a.size >= 3 }; p a
a = []; (1.5..inf).step(2) { |v| a << v; break if a.size >= 3 }; p a
a = []; (1..).step(-2) { |v| a << v; break if a.size >= 3 }; p a
a = []; (1.0..).step(-1.5) { |v| a << v; break if a.size >= 3 }; p a
a = []; (1..).step(2) { |v| a << v; break if a.size >= 3 }; p a
