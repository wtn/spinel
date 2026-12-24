# spinel: reject-unsupported: a class_eval block's include as a method's value, where the class has a subclass and super_method is called
module Two; attr_accessor :two; end
class P; end
class K < P; end
def mix = P.class_eval { include Two }
mix
p K.new.method(:two).super_method
