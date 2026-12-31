# IO.open of a descriptor where a socket class has an `open` of the program
require "socket"

class TCPSocket
  def self.open(x) = [:mine, x]
end

r, w = IO.pipe
w.puts "one", "two"
w.close
p IO.open(r.fileno, autoclose: false) { |io| io.gets }
p TCPSocket.open(3)
