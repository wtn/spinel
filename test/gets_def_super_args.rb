# A def of gets, readline or readlines that hands its arguments to Kernel's with super.
def gets(*a) = super

p gets, $_
p gets("o"), gets(2), gets(nil, 3)
p gets(chomp: true) rescue p $!.class

def readline(sep = $/, *a)
  line = super
  p $_
  line && line.upcase
end
p readline, readline("e")

class Reader
  def readlines(*a) = super
  def rest = readlines(4)
end

class Shout < Reader
  def readlines(*a) = super.map(&:upcase)
end
p Shout.new.rest, Reader.new.rest
p((readline rescue $!.class))
