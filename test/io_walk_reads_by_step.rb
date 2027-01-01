# A walk of an IO's each_line, each_char or each_byte Enumerator reads the IO
# as its block runs: lineno and pos are the step's, and the block may read on.
PATH = "io_walk_reads_by_step.#{Process.pid}.txt"
File.binwrite(PATH, "a\nb\nc\nd\n")

def open_it = File.open(PATH) { |f| yield f }

begin
  open_it { |f| f.each_line.with_index { |l, i| p [l, i, f.lineno, f.pos] } }
  open_it { |f| f.each_line.with_index(1) { |l, i| p [l, i, f.gets] } }
  open_it { |f| f.each_line(chomp: true).each_with_index { |l, i| p [l, i, f.lineno] } }
  open_it { |f| p f.each_line.with_index { |l, i| break [l, i] if i == 1 }, f.lineno, f.gets }
  open_it { |f| p f.each_line.map { |l| [l, f.lineno] } }
  open_it { |f| p f.each_line.with_index.map { |l, i| [l, i, f.lineno] } }
  open_it { |f| p f.each_line.select { |l| f.lineno == 2 } }
  open_it { |f| p f.each_line.each_with_object([]) { |l, a| a << f.lineno } }
  open_it { |f| f.each_char.with_index { |c, i| p [c, i, f.pos] if i < 3 } }
  open_it { |f| p f.each_char.with_index { |c, i| break i if c == "b" }, f.pos }
  open_it { |f| f.each_byte.with_index { |b, i| p [b, i, f.pos] if i < 3 } }
  open_it do |f|
    lines = f.each_line
    lines.with_index { |l, i| p [l, i, f.lineno] }
  end
  # a String's walk beside them
  text = "x\ny\n"
  p text.each_line.with_index { |l, i| p [l, i] }
  p text.each_char.with_index { |c, i| break c if i == 2 }
ensure
  File.delete(PATH)
end
