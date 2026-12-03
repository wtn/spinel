# A block that has a `next v` and ends in `break v`: a `next` hands its
# value to the yield, and the break value is the value of the call.
def relay = yield
def twice
  r = []
  r << yield(1)
  r << yield(2)
  r
end
$f = false
p(relay { next 1 if $f; break "two" })
p(relay { next "a" if $f; break 3.5 })
p(relay { next 1 if $f; break })
p(twice { |x| next x * 10 if x == 1; break x * 100 })
p(twice { |x| next x * 10 if x == 2; break :b })
p([1, 2, 3].map { |x| next x if x < 2; break x * 7 })
p([1, 2, 3].each_with_index.map { |x, i| next x if i == 0; break [x, i] })
v = relay { next 4 if $f; break 5 } + 1
p v
def deep
  r = relay { next 1 if $f; break 9 }
  r + 1
end
p deep
$n = 0
p(relay { $n += 1; next 0 if $n > 5; break $n })
pr = proc { next 1 if $f; break 2 }
begin
  p(pr.call)
rescue LocalJumpError => e
  puts "LocalJumpError: #{e.message}"
end
p((1..3).each { |x| next if x == 1; break x })
# several sites of one method, with Integer next values and breaks of other types
def relay3 = yield
$t = true
p(relay3 { next 1 if $t; break "s" })
p(relay3 { next 2 if $f; break 3 })
p(relay3 { next 4 if $f; break nil })
p(relay3 { next 5 if $f; break 6.5 })
