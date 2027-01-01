# An empty [] or {} in the last arm of a conditional whose other arm is a begin that only raises is the value.
def pick(x) = if x == 1 then (begin; raise "a"; ensure; puts "out"; end) else [] end

x = ARGV.size
p(if x == 1 then (begin; raise "a"; ensure; puts "out"; end) else [] end)
p(if x == 1 then (begin; raise "a"; ensure; puts "out"; end) else {} end)
p(if x == 1 then (begin; raise "a"; ensure; puts "out"; end) elsif x == 2 then 3 else [] end)

h = if x == 1 then (begin; raise "a"; ensure; puts "out"; end) else {} end
h[:a] = 1
list = pick(x)
list << 3
p h, list, pick(x).size

[5, 6].each do |i|
  y = unless i == 5
    begin
      raise "no five"
    ensure
      puts "out"
    end
  else
    []
  end
  p y
rescue => e
  puts e.message
end
