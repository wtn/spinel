# IO's own gets and puts are found ahead of a top-level def
def gets = "top gets"
def puts(*) = $stdout.write("top puts\n")

class IO
  def line = gets
  def note = (puts "in io"; nil)
end

File.write("tmp_io_reopen_top.txt", "one\n")
File.open("tmp_io_reopen_top.txt") { |f| p f.line }
File.open("tmp_io_reopen_top.txt") { |f| p f.instance_eval { gets } }
File.open("tmp_io_reopen_top.txt", "w") { |f| f.note }
p File.read("tmp_io_reopen_top.txt")
File.delete("tmp_io_reopen_top.txt")
puts "x"
p gets
