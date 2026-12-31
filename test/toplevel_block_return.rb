# A `return` in a block written at the top level ends the script when the
# method that kept the block calls it: the ensure clauses and the at_exit hooks
# run. In a Thread, a Fiber or a class body it raises LocalJumpError.
def keep(&b) = b

def try
  yield
rescue LocalJumpError => e
  p [e.message, e.reason, e.exit_value]
end

class Holder
  def initialize(&b) = @b = b
  def run(*a) = @b.call(*a)
end

class Late
  B = keep { return 1 }
  H = Hash.new { |h, k| return k }
  begin
    [1, 2].each { |x| return x if x == 2 }
  rescue LocalJumpError => e
    p [e.message, e.exit_value]
  end
end
try { Late::B.call }
try { Late::H[3] }

class Made
  def self.make(name, &b) = define_method(name, &b)
  make(:five) { |x| return 5 if x; 6 }
end
p Made.new.five(true), Made.new.five(false)

out = keep { |x| return x, 2 if x; :kept }
p out.call(nil)
try { Fiber.new(&out).resume(3) }
try { Thread.new(4, &out).tap { |t| t.report_on_exception = false }.join }
Thread.new { try { out.call(5) } }.join
Fiber.new { try { out.call(6) } }.resume

p lambda { keep { return 7 }.call; 8 }.call

at_exit { puts "hook" }
at_exit { try { out.call(9) } if false; puts "first hook" }

begin
  begin
    out.call(1)
  ensure
    raise "from the ensure"
  end
rescue => e
  p e.message
end

begin
  Holder.new { |x| begin; return x; ensure; puts "inner"; end; puts "no" }.run(1)
rescue Exception
  puts "no"
ensure
  puts "outer"
end
puts "not printed"
