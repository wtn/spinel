# With SPINEL_PLACE_SIBLINGS=2, the first thread main starts shares main's
# worker: main and that thread hand a token back and forth through two
# Queues, and a main that computes without waiting gives the thread slices
# (it sets the flag main spins on). The threads after it go to helpers.
ENV["SPINEL_PLACE_SIBLINGS"] = "2"
a = Queue.new
b = Queue.new
t = Thread.new { 1000.times { b << a.pop + 1 } }
x = 0
1000.times { a << x; x = b.pop }
t.join
p x
done = false
spin = Thread.new { done = true }
n = 0
n += 1 until done
spin.join
p done
more = Array.new(3) { |k| Thread.new { (1..10).sum * k } }
p more.map(&:value)
