# IO.popen's library reads the fileno of a value that may be an IO.
# StringIO#fileno is nil, and no StringIO is made here.
require "stringio"
x = IO.popen("echo ab")
p x.read
x.close
IO.popen(["echo", "cd"], err: [:child, :out]) { |io| p io.gets }

def number(x) = x.is_a?(Integer) ? x : x.is_a?(IO) ? x.fileno : nil
p number($stdin), number(7), number("a")
