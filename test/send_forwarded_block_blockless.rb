# A method's own &block handed to a send, or to sort on a boxed receiver,
# in a method each call of which is blockless: the call is the blockless
# call, as CRuby runs it. A send's arm with *args and a &block takes the
# arguments one by one.

# net-ldap's DN#method_missing forwards to the String, in a program where
# another class defines an attr_reader of a String method's name
class Expectation
  attr_reader :count
end
class DN
  def initialize(*args)
    @dn = args.join(",")
  end

  def method_missing(method, *args, &block)
    @dn.send(method, *args, &block)
  end
end
dn = DN.new("cn=a", "dc=b")
p dn.length
p dn.count("c")
p dn.count("c") { }

# Rack-style forwarder over a String and an Array
def fwd(obj, name, &block) = obj.__send__(name, &block)
p fwd("b", :upcase)
p fwd([3, 1], :sort)

def pub(obj, name, &block) = obj.public_send(name, &block)
p pub("b", :upcase)
p pub([3, 1], :sort)

# sort on a boxed receiver
def srt(obj, &b) = obj.sort(&b)
p srt([3, 1])
p srt(["b", "a"])

# an iterator through a send with *args, called blockless and with a block
def fwd_ewi(o, m, *a, &b) = o.__send__(m, *a, &b)
p fwd_ewi([3, 1], :each_with_index).to_a
p fwd_ewi([3, 1], :each_with_index) { |x, i| x }

# another method's local of the forwarded block's name, which a block of
# that method writes, leaves the iterator's forward split on block_given?
def run_other(o, m)
  b = nil
  [1].each { b = proc { |x| x } }
  o.__send__(m, &b)
end
p fwd_ewi([3, 1], :each_with_index).to_a
p run_other("b", :upcase)
