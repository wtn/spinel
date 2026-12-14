# Method#owner and UnboundMethod#owner of a builtin method: the class or
# module of CRuby that defines it (Comparable for between?, Enumerable for
# each_slice), or its singleton class.

class EI; include Enumerable; include Comparable; def each; yield 1; end; end
class Sub < String; end
ms = []
ms << 1.method(:between?) << 1.method(:instance_variable_get) << [].method(:each_slice) << Kernel.method(:puts) << Class.method(:name) << "a".method(:upcase)
ms << [].method(:map) << [].method(:first) << {}.method(:map) << (1..2).method(:each_slice) << (1..2).method(:size) << 1.method(:+) << 1.5.method(:between?)
ms << :a.method(:<=>) << :a.method(:<) << nil.method(:to_s) << nil.method(:inspect) << Object.new.method(:class) << Object.new.method(:inspect)
ms << EI.new.method(:each_slice) << EI.new.method(:between?) << EI.new.method(:clamp) << EI.new.method(:class) << Sub.new.method(:upcase)
ms << Integer.method(:sqrt) << String.method(:new) << File.method(:join) << Math.method(:sqrt) << Array.method(:new) << Array.method(:name)
ms << Class.instance_method(:new) << Array.instance_method(:each_slice) << Array.instance_method(:map) << Comparable.instance_method(:clamp) << Kernel.instance_method(:puts) << String.instance_method(:upcase)
ms << [1].method(:each_slice).unbind << 1.method(:between?).unbind << "a".method(:upcase).unbind
ms.each { |m| puts "#{m.name} #{m.owner.inspect}" }
ms.each { |m| puts m.unbind.owner.inspect if m.respond_to?(:unbind) }

um = Array.instance_method(:each_slice)
p um.owner, um.bind([1, 2, 3]).call(2).to_a
p um.bind_call([1, 2, 3], 1).to_a
um2 = Comparable.instance_method(:between?)
p um2.bind(3).call(1, 5)
p [1].method(:each_slice).unbind.bind([4, 5]).call(1).to_a
p 1.method(:between?).owner, 1.method(:between?).unbind.owner
p((um.bind(5).name))
