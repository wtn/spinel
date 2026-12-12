# Method#arity, #parameters and #owner on an instance of a program
# subclass of a builtin class: the program's defs and prepends first,
# then the builtin row.

class MyA < Array; end
class MyH < Hash
  def fetch(k) = 1
  def store(k, v) = super
end
module Pre
  def push(x) = super
end
class PA < Array; prepend Pre; end
module Inc
  def extra(a, b = 1) = a
end
class MyS < String
  include Inc
  def upcase(*) = super
end
class MyE < StandardError
  def message = "m"
end

ms = []
ms << MyA.new.method(:first) << MyA.new.method(:push) << MyA.new.method(:each_slice) << MyA.new.method(:map)
ms << MyH.new.method(:fetch) << MyH.new.method(:store) << MyH.new.method(:key?) << MyH.new.method(:merge)
ms << PA.new.method(:push) << PA.new.method(:first) << PA.new.method(:pop)
ms << MyS.new("a").method(:extra) << MyS.new("a").method(:upcase) << MyS.new("a").method(:center) << MyS.new("a").method(:between?)
ms << MyE.new.method(:message) << MyE.new.method(:full_message) << MyE.new.method(:backtrace)
ms << MyA.instance_method(:first) << MyH.instance_method(:fetch) << PA.instance_method(:push) << MyS.instance_method(:center)
ms.each { |m| puts "#{m.name} #{m.arity} #{m.parameters.inspect} #{m.owner.inspect}" }
ms.each { |m| puts m.unbind.owner.inspect if m.respond_to?(:unbind) }
p MyH.new.method(:fetch).call(:k), PA.new.method(:push).call(1), MyA.new.method(:push).call(1, 2)
p MyA.instance_method(:first).bind(MyA.new.push(7)).call
