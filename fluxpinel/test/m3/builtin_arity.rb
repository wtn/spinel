# Method#arity and Method#parameters of a builtin method, as CRuby gives
# them: from the class of the receiver and the modules it includes.

class E; extend Enumerable; def self.each; yield 1; end; end
class EI; include Enumerable; include Comparable; def each; yield 1; end; end
ms = []
ms << [1].method(:each_slice) << 1.method(:+) << "a".method(:center) << [].method(:push) << [].method(:map) << [].method(:first)
ms << 1.5.method(:round) << 1.method(:between?) << "s".method(:upcase) << "s".method(:sub) << "s".method(:length)
ms << {}.method(:fetch) << {}.method(:key?) << (1..3).method(:step) << (1..3).method(:include?) << :a.method(:to_proc) << :a.method(:<=>)
ms << method(:puts) << method(:p) << Kernel.method(:puts) << 1.method(:instance_variable_get) << Object.new.method(:class)
ms << EI.new.method(:each_slice) << EI.new.method(:between?) << EI.new.method(:clamp)
ms << E.method(:each_slice) << E.method(:map) << E.method(:first) << E.method(:name) << E.method(:new)
ms << Integer.method(:sqrt) << String.method(:new) << File.method(:join) << Math.method(:sqrt) << Class.instance_method(:new) << Array.instance_method(:each_slice)
ms << [1].method(:each_slice).unbind << Comparable.instance_method(:clamp) << Kernel.instance_method(:puts)
ms << 1.method(:times) << 1.method(:succ) << nil.method(:to_s) << true.method(:&) << [].method(:zip) << [].method(:sum) << {}.method(:merge)
ms.each { |m| puts "#{m.name} #{m.arity} #{m.parameters.inspect}" }

