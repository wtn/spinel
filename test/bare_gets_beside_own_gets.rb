class Source
  def gets = "from Source\n"
end

class Sub < Source
  def read = gets
end

def top_read = gets

class Reader
  def read = gets
  def self.read = gets
end

p gets
p top_read
p Reader.new.read
p Reader.read
p Source.new.gets
p Sub.new.read
p readline
p [1].map { gets }
while line = gets
  puts line
end
p gets
