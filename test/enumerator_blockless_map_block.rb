e = [1, 2].each_slice(1)
p e.map.with_index { |a, i| [a, i] }
p e.map.with_index(1) { |a, i| [a, i] }
p e.map.each { |a| a }
p e.collect.each_with_index { |a, i| a.sum + i }
p e.select.each { |a| a[0] > 1 }
p [1, 2].map.with_index(1) { |a, i| a * i }
p [1, 2].map.each { |a| a + 1 }
