# A method's own &block handed to a send, or to sort on a boxed receiver,
# where the method is called both blockless and with a block: each call
# runs the form its own block selects, as CRuby does.

def fwd(obj, name, &block) = obj.__send__(name, &block)
p fwd("b", :upcase)
p fwd([3, 1], :sort)
p fwd([3, 1, 2], :sort) { |a, b| b <=> a }

def pub(obj, name, &block) = obj.public_send(name, &block)
p pub([3, 1], :sort)
p pub([2, 3, 1], :sort) { |a, b| b <=> a }
p pub("b", :upcase)

def srt(obj, &b) = obj.sort(&b)
p srt([3, 1])
p srt(["b", "a"])
p srt([1, 2]) { |x, y| y <=> x }

# a reader through a forwarder, called both ways
class Proxy
  def initialize(body) = @body = body
  def method_missing(name, *args, &block) = @body.__send__(name, *args, &block)
  def respond_to_missing?(name, all = false) = @body.respond_to?(name, all)
end
px = Proxy.new(ARGV.empty? ? [5, 6, 7] : {})
p px.first(2)
p px.map { |x| x * 2 }
