# a program's own exit and abort on Process are called
module Process
  def self.exit(n = 0) = [:own, n]
end
def Process.abort(*a) = [:rest, a]
module A; end
module A::Process
  def self.exit(n) = [:path, n]
end
module A
  def self.go = Process.exit(2)
end

p Process.exit(1), A.go
p [1].map { Process.exit(3) }
p Process.abort("m")
