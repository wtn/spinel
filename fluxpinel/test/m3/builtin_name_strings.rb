# Strings that the interpreter makes from names of its own: an Encoding, a
# class, defined? and the to_s of ENV and ARGF.
p __ENCODING__, __ENCODING__.name, __ENCODING__.equal?(Encoding::UTF_8)
p eval("# encoding: ASCII-8BIT\n__ENCODING__"), eval("# encoding: US-ASCII\n__ENCODING__")
p :abc.encoding, :"é".encoding, Encoding::BINARY, Encoding::US_ASCII
p Encoding.compatible?(:a, :b), Encoding.compatible?("é", :b)
names = [Integer, Kernel, Process::Status, Thread::Backtrace::Location, Binding, Ruby]
p names.map(&:name), names.map(&:to_s), names.map(&:inspect)
p names.join(","), [1, [2, nil]].join,  names.to_h { |c| [c.name, c] }.keys, "#{Float} #{Comparable}"
puts Math, [Symbol, [Struct]]
puts format("%s %p", Range, Rational)
p Marshal.load(Marshal.dump([Array, Math]))
p Integer.name.frozen?, Integer.to_s.frozen?, Integer.to_s << "x", Integer
kinds = [defined?(x), defined?(p), defined?(String), defined?(@a), defined?(3), defined?(yield), defined?(a = 1)]
p kinds, defined?(String).frozen?
p ENV.to_s, ARGF.to_s, ARGF.to_s << "!"
begin
  Integer.nope
rescue NoMethodError => e
  p e.message
end
kept = 200.times.map { |i| [__ENCODING__, Integer.name, "#{String}#{i}", defined?(i), :a.encoding.to_s] }
GC.start
p kept.uniq { |k| k.values_at(0, 1, 3, 4) }.size, kept.last
