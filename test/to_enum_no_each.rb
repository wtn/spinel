o = Object.new
e = o.to_enum
p e.class
p e.map.class
p o.to_enum(:foo).class
p Object.new.to_enum.map.class
p Object.new.enum_for(:bar).select.class
begin
  e.to_a
rescue NoMethodError => x
  p x.class, x.message
end
begin
  e.first
rescue NoMethodError => x
  p x.class
end
begin
  o.to_enum(:foo).next
rescue NoMethodError => x
  p x.message
end
pr = nil
p o.to_enum.map(&pr).class
class Foo
  def each
    yield 1
    yield 2
  end
end
p Foo.new.to_enum.to_a
p Foo.new.enum_for(:each).map { |v| v * 2 }
class Bar
  def items
    yield 5
    yield 6
  end
end
b = Bar.new
f = b.to_enum(:items)
p f.next
p f.to_a
