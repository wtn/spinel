# A program that reopens Range and also holds a Range of Times: a method
# of the reopen reaches the Time range with self boxed. Counting it or
# reading its elements is CRuby's TypeError (it has no succ), and a Range is
# frozen whatever its kind; a size of a Float or String range asks for the
# count a Range answers, nil or a TypeError.
class Range
  def n = count
  def fz = frozen?
  def rev1 = reverse_each.first(1)
  def ea2 = each.first(2)
  def sz = size
  def ends = [self.begin.class, self.end.class]
end

def t(label)
  p [label, yield]
rescue => e
  p [label, e.class, e.message]
end

tr = Time.at(0)..Time.at(100)
t(:count) { tr.n }
t(:frozen) { tr.fz }
t(:reverse_each) { tr.rev1 }
t(:each) { tr.ea2 }
t(:ends) { tr.ends }
t(:int_size) { (1..5).sz }
t(:float_size) { (1.0..5.0).sz }
t(:string_size) { ("a".."e").sz }
t(:int_count) { (1..5).n }
t(:float_frozen) { (1.0..5.0).fz }
t(:string_frozen) { ("a".."e").fz }
