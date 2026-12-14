# A concern's hook runs the included block as the class's. The program has a text eval in a method
# it names (a Symbol literal), so it may define any method name and the hook cannot be placed at
# the mixin: the program is refused, as its block would be lost.
class Module
  def attr_reader_text(*syms)
    syms.each do |sym|
      class_eval(<<-EOS, __FILE__, __LINE__ + 1)
        def self.#{sym}
          @@#{sym}
        end
      EOS
    end
  end
end
p Module.method_defined?(:attr_reader_text)

module Concern
  def append_features(base)
    base.class_eval(&@_included_block) if instance_variable_defined?(:@_included_block)
    super
  end

  def included(base = nil, &block)
    @_included_block = block if base.nil?
  end
end

module Greeter
  extend Concern
  included do
    def hi = :hi
  end
end

class Person
  include Greeter
end

p Person.new.hi
