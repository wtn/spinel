# IO.new and File.new with a splat after the first argument, where the program reopens IO and File
class IO
  def two = 2
end
class File
  def three = 3
end
mode = ["r"]
f = IO.new(IO.sysopen(__FILE__), *mode)
p f.two, f.gets.size
f.close
f = File.new(__FILE__, *mode)
p f.three, f.gets.size
f.close
