# spinel: int64
# IO#lineno: #rewind starts it again and #reopen goes on; a read the limit cuts
# before the separator ends no line.
path = "io_lineno_counts_#{Process.pid}.txt"
File.write(path, "a\nbb\nccc\n")
io = File.open(path)
io.gets
io.gets
io.rewind
p io.lineno
p io.gets, io.lineno
io.reopen(path)
p io.lineno
io.gets
p io.lineno

# [data, separator, limit]
[["a\n", "\n", 1], ["a\n", "\n", 2], ["ab", "\n", 2], ["ab", "\n", 3], ["ab", "\n", 1],
 ["abcd", nil, 2], ["abcd", nil, 9], ["a\n\n\nb\n", "", 2], ["a\n\n\nb\n", "", 3],
 ["xxyyxx", "yy", 3], ["xxyyxx", "yy", 4], ["héllo\n", "\n", 2]].each do |data, sep, limit|
  File.write(path, data)
  File.open(path) do |f|
    seen = []
    while (line = f.gets(sep, limit))
      seen << [line, f.lineno]
    end
    p seen
  end
end

File.write(path, "a\nb\n")
io = File.open(path)
begin
  io.lineno = 2**62
rescue RangeError => e
  p e.message
end
p io.lineno, defined?($.)
io.close
File.delete(path)

# $. takes a C int
[2**62, 2**31].each do |n|
  $. = n
rescue RangeError => e
  p e.message
end
$. = 2.9
p $.
