# IO.open defined through another constant that is IO
Stream = IO
class Stream
  def self.open(x) = [:custom, x]
end

p IO.open(1)
