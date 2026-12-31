# a bare gets, puts, print or printf with an IO as self is IO's method, not Kernel's
class IO
  def second = (gets; gets)
  def pair
    a = gets
    b = self.gets
    [a, b]
  end
  def limited = [gets(2), gets(chomp: true), gets(nil)]
  def blocks = Array.new(2) { gets }
  def last_line = (gets; $_)
  def rest = (n = 0; n += 1 while gets; n)
  def rewound = (gets; rewind; gets)
  def others = [readline, getc, read(2), readlines]
  def in_lambda = -> { gets }.call
  def in_proc = proc { [1, 2].map { gets } }.call
  def in_thread = Thread.new { getc + gets }.value
  def in_fiber = Fiber.new { Fiber.yield gets; gets }
  def report
    puts "a", 1
    print "b\n"
    printf("%d\n", 2)
    putc "c"
    -> { puts "d" }.call
    nil
  end
  define_method(:defined_one) { gets }
end

class File
  def from_file = gets
end

module Reads
  def from_module = gets
end
class IO
  include Reads
end

def with_file
  File.open("tmp_io_reopen_bare.txt") { |f| p yield(f) }
end

File.write("tmp_io_reopen_bare.txt", "one\ntwo\nthree\nfour\n")
with_file { |f| f.second }
with_file { |f| f.pair }
with_file { |f| f.limited }
with_file { |f| f.blocks }
with_file { |f| f.last_line }
with_file { |f| f.rest }
with_file { |f| f.rewound }
with_file { |f| f.others }
with_file { |f| f.in_lambda }
with_file { |f| f.in_proc }
with_file { |f| f.in_thread }
with_file { |f| fiber = f.in_fiber; [fiber.resume, fiber.resume] }
with_file { |f| f.defined_one }
with_file { |f| f.from_file }
with_file { |f| f.from_module }

with_file { |f| f.instance_eval { gets; gets } }
with_file { |f| f.instance_eval { self.gets } }
with_file { |f| f.instance_eval { [getc, readline, eof?] } }
with_file { |f| f.instance_exec(3) { |n| gets(n) } }
with_file { |f| f.instance_eval { [1, 2].map { gets } } }
with_file { |f| f.instance_eval { [@none, gets] } }

File.open("tmp_io_reopen_bare.txt", "w") { |f| f.report }
p File.read("tmp_io_reopen_bare.txt")
File.open("tmp_io_reopen_bare.txt", "w") { |f| f.instance_eval { puts "x"; self.puts "y"; print "z" } }
p File.read("tmp_io_reopen_bare.txt")
File.delete("tmp_io_reopen_bare.txt")

r, w = IO.pipe
w.report
w.close
p r.blocks
$stdout.report
puts

# a block that runs on another object prints with Kernel's
class Other
end
class IO
  def on_other = Other.new.instance_eval { puts "other" }
  def on_string = "abc".instance_eval { puts size }
  def on_given(object) = object.instance_eval { puts "given" }
  def on_class = Other.class_eval { puts "class" }
  def on_struct = Struct.new(:a) { puts "struct" }
  def on_self = instance_eval { Kernel.puts "kernel"; puts "self" }
end
reader, writer = IO.pipe
writer.on_other
writer.on_string
writer.on_given(Other.new)
writer.on_class
writer.on_struct
writer.on_self
writer.instance_eval { Kernel.puts "kernel"; puts "own" }
writer.close
p reader.read
