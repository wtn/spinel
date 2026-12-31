def Warning.warn(m, category: nil)
  puts "own #{m.inspect} #{category.inspect}"
end
def cat(x)
  puts "cat"
  x
end
def msg(x)
  puts "msg #{x}"
  x
end
warn(msg("a"), msg("b"), category: cat(:experimental))
warn("c", category: cat(nil))
warn("s", category: "experimental")
warn("d", category: cat(:deprecated))
opts = { category: :experimental }
warn("o", **opts)
warn("e", **{})
warn("u", uplevel: 0, **opts)
warn("both", **opts, category: nil)
warn("n", **nil)
warn(*["x", "y"])
warn(*[])
warn(*[], category: :experimental)
warn
warn(nil)
warn("")
warn("nl\n")
warn(["p", ["q"]], 1, :sym, 2.5)
warn("é", "日本")
warn("up", uplevel: 0)
def lib = warn("lib", uplevel: 1)
lib
begin
  warn("bad", category: :nope)
rescue ArgumentError => e
  p e.message
end
begin
  warn("bad", category: 5)
rescue TypeError => e
  p e.class
end
begin
  warn("bad", nope: 1)
rescue ArgumentError => e
  p e.message
end
p warn("value")
x = [1, 2].map { |i| warn("in block #{i}"); i }
p x
Kernel.warn("kernel", "two")
send(:warn, "sent")
method(:warn).call("method")
%w[a b].each(&method(:warn))
Warning[:deprecated] = true
warn("dep on", category: :deprecated)
$VERBOSE = nil
warn(msg("quiet"))
warn("quiet", category: :experimental)
$VERBOSE = true
warn("loud")
