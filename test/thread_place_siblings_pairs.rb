# SPINEL_PLACE_SIBLINGS=2 places the two threads a creator starts back to
# back on one helper. Pairs that hand a token through Queues, a pair that
# waits on a ConditionVariable, threads a thread starts, and CPU-bound
# siblings answer as they do with each thread on its own helper.
ENV["SPINEL_PLACE_SIBLINGS"] = "2"
results = Array.new(4) do |k|
  a = Queue.new
  b = Queue.new
  srv = Thread.new { 1000.times { b << a.pop + k } }
  cli = Thread.new { x = 0; 1000.times { a << x; x = b.pop }; x }
  srv.join
  cli.value
end
p results

m = Mutex.new
cv = ConditionVariable.new
box = []
waiter = Thread.new { m.synchronize { cv.wait(m) while box.size < 3; box.dup } }
filler = Thread.new { 3.times { |i| m.synchronize { box << i; cv.signal } } }
filler.join
p waiter.value

outer = Thread.new do
  q = Queue.new
  inner = [Thread.new { 5.times { |i| q << i } }, Thread.new { Array.new(5) { q.pop }.sum }]
  inner[0].join
  inner[1].value
end
p outer.value

sums = Array.new(6) { |k| Thread.new { s = k; 20_000.times { |i| s = (s * 31 + i) % 1_000_003 }; s } }.map(&:value)
p sums
