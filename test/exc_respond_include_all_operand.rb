# spinel: gc-stress
# the second argument of respond_to? on an exception: another respond_to? of
# a name not asked before, or an object made while the receiver is a new
# exception
class Loud
  def respond_to?(name, all = false) = super
end
class Wide
  attr_accessor :field0, :field1, :field2, :field3, :field4, :field5, :field6, :field7
  attr_accessor :field8, :field9, :field10, :field11, :field12, :field13, :field14, :field15
  attr_accessor :field16, :field17, :field18, :field19, :field20, :field21, :field22, :field23
  attr_accessor :field24, :field25, :field26, :field27, :field28, :field29, :field30, :field31
  attr_accessor :field32, :field33, :field34, :field35, :field36, :field37, :field38, :field39
end
class KeyError
  def m0 = 0
  def m1 = 1
  def m2 = 2
  def m3 = 3
  def m4 = 4
  def m5 = 5
  def m6 = 6
  def m7 = 7
  def m8 = 8
  def m9 = 9
  def m10 = 10
  def m11 = 11
  def m12 = 12
  def m13 = 13
  def m14 = 14
  def m15 = 15
  def m16 = 16
  def m17 = 17
  def m18 = 18
  def m19 = 19
end
begin
  {}.fetch(:a)
rescue KeyError => e
  p e.respond_to?(:m0, e.respond_to?(:m1, e.respond_to?(:m2, e.respond_to?(:m3, e.respond_to?(:m4,
    e.respond_to?(:m5, e.respond_to?(:m6, e.respond_to?(:m7, e.respond_to?(:m8, e.respond_to?(:m9,
    e.respond_to?(:m10, e.respond_to?(:m11, e.respond_to?(:m12, e.respond_to?(:m13, e.respond_to?(:m14,
    e.respond_to?(:m15, e.respond_to?(:m16, e.respond_to?(:m17, e.respond_to?(:m18, e.respond_to?(:m19
    ))))))))))))))))))))
end

def fresh(n) = KeyError.new("k" * n)
def count(s, n)
  hits = 0
  20.times { hits += 1 if fresh(n).respond_to?(:m0, ->(x) { s + x }) }
  hits
end
p count("s", 3)
p Loud.new.respond_to?(:m0), Wide.new.respond_to?(:field39=)
