# public_send on self in a parent's method where a subclass takes its own definition away again: the visibility is
# that of the method the object then inherits.
class Base
  def call_hid = public_send(:hid)
  def call_prot = self.public_send(:prot)
  def call_open = public_send(:open)
  def open = "open"
  private def hid = "hid"
  protected def prot = "prot"
end
class Removed < Base
  def hid = "own hid"
  def prot = "own prot"
  private def open = "own open"
  remove_method :hid, :prot, :open
end
class Below < Removed; end
class Again < Removed
  def hid = "again"
end

def try(o, name)
  p o.send(name)
rescue NoMethodError => e
  puts e.class
end

[Base, Removed, Below].each do |k|
  %i[call_hid call_prot call_open].each { |name| try(k.new, name) }
end
%i[call_prot call_open].each { |name| try(Again.new, name) }
