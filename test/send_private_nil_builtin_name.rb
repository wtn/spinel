# A send of a private method of a reopened NilClass, on a variable that may be
# nil: a name the builtin has too, `&.`, a nil argument, and a name computed at
# run time.
class NilClass
  private def succ = nil
  private def size = :nil_size
  private def empty? = [1]
  private def upcase = 7
  private def chars = :nil_chars
  private def fill(a = 5, b = 2.5) = [:nil, a, b]
  protected def key(k: 1) = [:nil, k]
  def floor = :nil_floor
end

class Object
  def key(k: 1) = [:object, k]
  private def fill(*a, **k) = [:object, a]
end

def int(f) = f ? 3 : nil
def float(f) = f ? 1.5 : nil
def text(f) = f ? "x" : nil
def run(o, name) = o.send(name)

[true, false].each do |f|
  i = int(f)
  n = float(f)
  t = text(f)
  p i.send(:succ), t.send(:size), t.__send__(:upcase)
  p i&.send(:succ), t&.send(:size), t&.__send__(:upcase), n&.floor
  p n.send(:floor)
  p n.__send__(:fill, nil), n.send(:fill, 1, nil), i.send(:fill)
  p(case n.__send__(:fill, nil) when Integer then 1 when String then 2 else 3 end)
  p i.__send__(:key, k: 5)
  [:empty?, :size, :upcase, :chars].each { |name| p run(text(f), name) }
end
