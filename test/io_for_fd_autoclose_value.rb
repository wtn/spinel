# autoclose: takes any value: nil and an absent key are the default (true),
# from a variable, a call or a `**` hash.
# (a pipe for each: a dropped IO may close its descriptor)
def show(io, n) = p([io.autoclose?, io.fileno == n])
$held = []
def fd
  pipe = IO.pipe
  $held << pipe
  pipe[1].fileno
end
n = fd
values = [false, nil, true, 0, "x"]
values.each { |v| show(IO.for_fd(n = fd, autoclose: v), n) }
values.each { |v| show(IO.new(n = fd, "w", autoclose: v), n) }
values.each { |v| show(File.new(n = fd, autoclose: v), n) }
v = nil
show(IO.for_fd(n = fd, mode: "w", autoclose: v), n)
def off = false
def none = nil
show(IO.for_fd(n = fd, autoclose: off), n)
show(IO.new(n = fd, autoclose: none), n)
show(File.new(n = fd, "w", autoclose: nil), n)
show(File.open(n = fd, autoclose: off), n)
show(IO.for_fd(n = fd, autoclose: (p(:asked); false)), n)
[{}, {autoclose: false}, {autoclose: nil}, {autoclose: 1}, {bogus: 1}].each do |o|
  show(IO.for_fd(n = fd, **o), n)
  show(IO.for_fd(n = fd, "w", **o), n)
  show(IO.new(n = fd, **o), n)
  show(File.new(n = fd, **o), n)
end
o = {autoclose: false}
show(IO.for_fd(n = fd, autoclose: true, **o), n)
show(IO.for_fd(n = fd, **o, autoclose: true), n)
o = {mode: "w", autoclose: false}
show(IO.for_fd(n = fd, **o), n)
show(IO.new(n = fd, **o), n)
# operands run in the order written, a `**` among them
def t(x)
  p x.class
  x
end
e = {}
o = {autoclose: false}
show(IO.for_fd(t(n = fd), autoclose: t(false), **e), n)
show(IO.new(t(n = fd), t("w"), **t(o)), n)
show(File.new(t(n = fd), autoclose: t(true), **e), n)
show(File.new(t(n = fd), mode: t("w"), **e), n)
show(IO.for_fd(t(n = fd), **t(o), autoclose: t(nil)), n)
