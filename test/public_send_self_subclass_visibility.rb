# public_send on self asks the visibility the method has in the class of the object: a subclass may open or close it.
class Base
  private def hid(*a) = [:base, *a]
  protected def prot = 2
  def open = 3
  def call_hid = public_send(:hid, 1)
  def call_prot = self.public_send(:prot)
  def call_open = public_send("open")
end
class Own < Base
  def hid(*a) = "own #{a}"
  def prot = 7
  private def open = 8
end
class Words < Base
  public :hid, :prot
  protected :open
end
class Plain < Base; end
class Closed < Own; private :hid; end
class Below < Own; end
class Undone < Base; undef_method :open; end

def try(o, name)
  p o.send(name)
rescue NoMethodError => e
  puts e.message
end

[Base, Own, Words, Plain, Closed, Below, Undone].each do |k|
  %i[call_hid call_prot call_open].each { |name| try(k.new, name) }
end
