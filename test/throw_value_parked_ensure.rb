# the value of a throw is kept while an ensure on its way waits and other threads collect
def thrower(i) = throw(:out, "v#{i}" * 2)
def caught(i)
  value = catch(:out) do
    begin
      thrower(i)
    ensure
      sleep 0.0002
      GC.start if i % 10 == 0
    end
  end
  value != "v#{i}" * 2
end
def in_fiber(i)
  fiber = Fiber.new do
    value = catch(:out) do
      begin
        thrower(i)
      ensure
        Fiber.yield
      end
    end
    value != "v#{i}" * 2
  end
  fiber.resume
  GC.start
  Array.new(50) { |n| "o#{n}" * 2 }
  fiber.resume
end
p Array.new(8) { |t| Thread.new { (0...200).count { |i| caught(t * 1000 + i) } } }.map(&:value)
p (0...100).count { |i| in_fiber(i) }
