# IO.sysopen, Kernel#test, and a command with a NUL
require "tmpdir"
def try
  yield
rescue StandardError, NoMethodError => e
  "#{e.class}: #{e.message}"
end
class Pth; def initialize(s) = @s = s; def to_path = @s; end
class Num; def to_int = "e".ord; end
Dir.mktmpdir do |dir|
  Dir.chdir(dir) do
    File.write("f", "hello")
    Dir.mkdir("d")
    File.symlink("f", "l")
    File.link("f", "h")
    fd = IO.sysopen("f")
    io = IO.new(fd)
    p fd.class, fd > 2, io.read, io.close_on_exec?
    io.close
    [["w", 0640], ["a"], ["w+x"], [File::WRONLY | File::CREAT | File::EXCL, 0600], ["wx"], [nil], ["r:utf-8"], ["rb+"]].each do |args|
      name = "n#{args.first.to_s.gsub(/\W/, "_")}"
      File.write(name, "old") if args.first.nil? || args.first.to_s.start_with?("r")
      IO.new(IO.sysopen(name, *args), args.first.to_s.match?(/\Ar|\A\z/) ? "r" : "w").close
      p [args, File.size(name), File.stat(name).mode.to_s(8)]
    end
    [["zz"], ["d", "w"], ["f", "wx"], ["f", "q"], ["f", ""], ["f", :r], [nil], [1], [], ["f", "r", 0, 1], ["a\0b"], ["f", "rx"], ["f", "r", "x"]].each { |a| p try { IO.sysopen(*a).class } }
    p File.sysopen(Pth.new("f")).class, IO.respond_to?(:sysopen), IO.method(:sysopen).arity
    %w[f d l h none /dev/null].each do |f|
      puts "#{f} #{"efdlSpbcrRwWxXszugkoOG".each_char.map { |c| "#{c}#{test(c, f).inspect[0]}" }.join(" ")}"
      p "MAC".each_char.map { |c| try { test(c, f) == File.public_send({ "M" => :mtime, "A" => :atime, "C" => :ctime }[c], f) } }
    end
    File.utime(100, 100, "d")
    File.utime(200, 200, "f")
    p %w[- = < >].map { |c| [test(c, "f", "h"), test(c, "f", "l"), test(c, "f", "d"), test(c, "d", "f"), test(c, "f", "none"), test(c, "none", "f")] }
    p test("e".ord, "f"), test(Num.new, "f"), test("ed", "f"), test("d", Pth.new("d")), File.open("f") { |io| test("s", io) }
    [["q", "f"], [0, "f"], [39, "f"], [92, "f"], [10, "f"], [127, "f"], [200, "f"], ["", "f"], [nil, "f"], [:e, "f"], ["e", nil], ["e", "a\0"], ["e"], [], ["e", "f", "f"], ["=", "f"]].each { |a| p try { test(*a) } }
    p respond_to?(:test), respond_to?(:test, true), Kernel.test("d", "d"), method(:test).call("f", "f"), try { 1.test("e", "f") }
    # the mode of IO.new on a descriptor
    [[0, 0], [0, 1], [0, "r+"], [0, nil], [1, 1], [1, "r"], [2, 2], [2, "a"], [2, File::RDWR | File::APPEND], [9, 9], [0, "q"], [0, 0.0]].each do |flags, mode|
      fd = IO.sysopen("f", flags)
      p [flags, mode, try { io = IO.new(fd, mode); r = [try { io.read(2) }, try { io.write("h") }]; io.close; r }]
    end
    p try { system("pwd", chdir: "d\0") }, IO.popen("pwd", chdir: Pth.new("d")).read.end_with?("/d\n"), try { exec("pwd", chdir: "d\0") }
    r, w = IO.pipe
    system("pwd", chdir: Pth.new("d"), out: w)
    w.close
    p r.read.end_with?("/d\n")
  end
end
[{ "A" => "a\0" }, { "A\0" => "a" }, { "A=" => "a" }, { "A" => 1 }, { A: "x" }].each do |env|
  p try { system(env, "true") }, try { spawn(env, "true").class }, try { exec(env, "true") }
end
p system({ "A" => nil, "B" => "b" }, "true"), try { exec("echo a\0") }, try { exec("echo", "a\0") }
x = "a\0"
p try { `echo #{x}b` }, try { `echo a\0b` }, `echo ok`
class Own; def test(x) = x * 2; def go = test(4); end
p Own.new.go
