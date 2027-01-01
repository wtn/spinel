# IO.open where IO is another constant, by an assignment to a path or by a multiple assignment
module Net
  class Base
    def self.open(x) = [:base, x]
  end
end
Net::IO = Net::Base
module Net
  def self.go = IO.open(4)
end
p Net.go

module Web
  class Base
    def self.open(x) = [:web, x]
  end
  IO, Other = Base, 1
  def self.go = IO.open(5)
end
p Web.go
