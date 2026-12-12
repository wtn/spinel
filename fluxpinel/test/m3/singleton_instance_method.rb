def t; r = yield; puts r.inspect; rescue Exception => e; puts "#{e.class}: #{e.message}"; end
module M; def m(x, y = 1); :m; end; end
class A
  class << self
    def one(a); :one; end
    private def priv(b); :priv; end
  end
  def self.x(c, *d); :x; end
  extend M
end
sc = A.singleton_class
t { sc.public_instance_method(:one).parameters }
t { sc.instance_method(:one).parameters }
t { sc.instance_method(:x).parameters }
t { sc.public_instance_method(:x).parameters }
t { sc.instance_method(:m).owner }
t { sc.public_instance_method(:m).parameters }
t { sc.instance_method(:priv).parameters }
t { sc.public_instance_method(:priv) }
t { sc.instance_method(:one).bind_call(A, 1) }
t { sc.instance_method(:x).bind_call(A, 1) }
t { sc.instance_method(:m).bind_call(A, 1) }
t { sc.instance_method(:priv).bind_call(A, 1) }
t { sc.instance_method(:one).owner }
t { sc.instance_method(:nope) }
t { sc.public_instance_method(:nope) }
t { sc.instance_method(:one).bind_call(Object, 1) }
t { sc.instance_method(:one).bind(A).call(2) }
t { sc.instance_method(:one).name }
t { sc.instance_method(:one).arity }
t { sc.method_defined?(:one) }
t { sc.public_method_defined?(:priv) }
t { sc.private_method_defined?(:priv) }
class B < A; end
t { B.singleton_class.instance_method(:one).owner }
t { B.singleton_class.instance_method(:one).bind_call(B, 3) }
o = Object.new
def o.sing(z); end
t { o.singleton_class.instance_method(:sing).parameters }
t { A.singleton_class.instance_method(:new).owner }
t { A.method(:x).owner }
t { B.method(:x).owner }
t { A.method(:m).owner }
t { A.method(:x).unbind.bind_call(B, 5) }
t { A.method(:x).unbind.bind(Object) }
