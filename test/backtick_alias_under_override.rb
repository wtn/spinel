# an alias of Kernel's ` keeps Kernel's method where the class gives ` a
# method of its own
class R
  alias old `
  def `(s)
    return "stub" if s == "x"
    "r:" + old(s)
  end
  def run(c) = `#{c}`
  def sent = send(:old, "echo sent")
  def held = method(:old).call("echo held")
end
class S < R
  def go = old("echo sub")
end
p R.new.run("x"), R.new.run("echo a"), R.new.sent, R.new.held, S.new.go
p R.new.respond_to?(:old), R.new.respond_to?(:old, true)
begin
  R.new.old("echo")
rescue NoMethodError => e
  puts e.message
end

# no method of its own
class N
  alias_method :sh, :`
  def run = sh("echo b; exit 3")
end
p N.new.run, $?.exitstatus

# over a superclass's method of the alias's name
class P
  def old(s) = [:p, s]
  def go = old("echo p")
end
class Q < P
  alias old `
end
p Q.new.go, P.new.go

# a module's, and a singleton's
module M
  alias plain `
  def `(s) = "m:" + plain(s)
  def run = `echo c`
end
class A
  include M
end
class T
  class << self
    alias old `
    def `(s) = "t:" + old(s)
  end
  def self.run = `echo d`
end
p A.new.run, T.run
