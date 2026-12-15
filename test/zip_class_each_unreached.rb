# A class value of the program answers each, and a send by a computed name
# passes a Class as its argument. CRuby iterates a Class that answers each,
# which zip of a Class value here does not (it is NotImplementedError where
# it runs), but the zip arm of the send is never reached: the send calls hi,
# and the program builds and runs.
class Host
  def self.each
    yield 10
    yield 20
  end
end
module Plugin
  def self.hi(x = nil) = :hi
end

nm = [:hi, :equal?].first
t = [Plugin, Host].first
p t.send(nm, Host)
