require_relative "throwthrough"
# throw, break and return pass through the C frames that protect a call
log = []
p(catch(:a) { Through.rescue_(-> { throw :a, 1 }) })
p(catch(:a) { Through.rescue2(-> { throw :a, 2 }) })
p(catch(:a) { Through.ensure_(-> { throw :a, 3 }) })
p Through.ensured
p(catch(:a) { Through.passes(-> { throw :a, 4 }, log) })
p(catch(:a) { Through.stops(-> { throw :a, 5 }) })

def pass(log, &block) = Through.passes(block, log)
p(pass(log) { break 6 })
def returns(log)
  Through.passes(proc { return 7 }, log)
  :no
end
p returns(log)
p log

# nested: the inner catch is between the two C frames
p(catch(:outer) do
  Through.ensure_(lambda do
    p(catch(:inner) { Through.rescue_(-> { throw :inner, 8 }) })
    throw :outer, 9
  end)
end)
p Through.ensured
begin
  Through.passes(-> { raise ArgumentError, "as before" }, log)
rescue ArgumentError => e
  p e.message
end
p Through.rescue_(-> { raise "x" })
