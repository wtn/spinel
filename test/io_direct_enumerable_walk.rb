# A method of Enumerable called on an IO itself reads one line for each step,
# and the walks that answer the receiver answer the IO.
PATH = "io_direct_enumerable_walk.#{Process.pid}.txt"
File.binwrite(PATH, "a\nb\nc\n")

def open_it = File.open(PATH) { |f| yield f }
def pairs(io) = io.each_with_index { |l, i| yield [l, i] }
def entries_of(io, &b) = io.each_entry(&b)
def place(io, line) = io.each_with_index { |l, i| return i if l == line }

seen = []
add = proc { |l| seen << l }

begin
  open_it do |f|
    r = f.each_with_index { |l, i| p [l, i, f.lineno] }
    p r.equal?(f), r.class
  end
  p open_it { |f| f.each_slice(2) { |a| p [a, f.lineno] } }.closed?
  p open_it { |f| f.each_cons(2) { |a, b| p [a, b, f.lineno] } }.closed?
  p open_it { |f| f.reverse_each { |l| p l } }.closed?
  p open_it { |f| f.each_entry { |l| p [l, f.lineno] } }.closed?
  p open_it { |f| pairs(f) { |x| p x } }.closed?
  p open_it { |f| [place(f, "b\n"), f.lineno] }
  # a break's value
  open_it { |f| x = f.each_with_index { |l, i| break i + 5 if i == 1 }; p x, f.lineno }
  open_it { |f| p f.each_slice(1) { |a| break a }, f.reverse_each { |l| break l }; f.rewind; p f.each_entry { break } }
  # `&.` on an IO or nil
  [File.open(PATH), nil].each do |f|
    p f&.each_with_index { |l, i| break l if i == 2 }, f&.each_slice(1) { }.class, f&.each_cons(9) { |a| break a }.class
    f&.close
  end
  # the arguments of each
  open_it { |f| p f.each_with_index("b") { |l, i| p [l, i] }.equal?(f) }
  open_it { |f| f.each_entry("") { |l| p l } }
  open_it { |f| p f.reverse_each("b", chomp: true) { |l| p l }.equal?(f) }
  # a step reads the IO: lineno is the step's, and the block may read on
  open_it { |f| p f.map { |l| [l, f.lineno] } }
  open_it { |f| p f.map { |l| [l, f.gets] } }
  open_it { |f| p f.select { f.lineno == 2 } }
  open_it { |f| p f.reject { f.lineno == 2 } }
  open_it { |f| p f.inject(0) { |a, _| a + f.lineno } }
  open_it { |f| p f.each_with_object([]) { |_, a| a << f.lineno } }
  open_it { |f| p f.sum { f.lineno }, f.lineno }
  open_it { |f| p f.sort_by { -f.lineno } }
  open_it { |f| p f.uniq { f.lineno / 2 } }
  open_it { |f| p f.each_with_index.map { |l, i| [l, i, f.lineno] } }
  # a block handed on by & runs, and the value is the IO or its caller's break
  open_it { |f| p f.each_entry(&add).equal?(f), f.rewind, f.each_slice(2, &add).equal?(f), seen }
  open_it { |f| p entries_of(f) { |l| p l }.equal?(f) }
  open_it { |f| p entries_of(f) { |l| break l } }
  open_it { |f| p f.each_entry("b", &->(l) { p l }).equal?(f) }
  # a nil separator with a limit, and a rest parameter
  open_it { |f| p f.each_entry(nil, 3) { |l| p l }.equal?(f) }
  open_it { |f| p f.each_with_index { |*x| p x }.equal?(f) }
  open_it { |f| p f.each_with_index { |*x| break x if f.lineno == 2 } }
ensure
  File.delete(PATH)
end
