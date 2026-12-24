# delegate.rb -- Delegator, SimpleDelegator and DelegateClass, in Ruby.
#
# The library of CRuby makes Delegator from BasicObject and a copy of Kernel
# with some methods taken out (Kernel.dup, undef_method). Fluxpinel copies no
# builtin module, so Delegator includes Kernel and takes the methods out of
# itself. It defines to_s, inspect, !~, ===, <=> and hash as calls of the
# target.

class Delegator < BasicObject
  include ::Kernel

  alias __raise__ raise
  private :__raise__

  def self.const_missing(name)
    ::Object.const_get(name)
  end

  def initialize(obj)
    __setobj__(obj)
  end

  # The target, or the value of the block when there is none.
  def __getobj__
    __raise__ ::NotImplementedError, "need to define '__getobj__'"
  end

  def __setobj__(obj)
    __raise__ ::NotImplementedError, "need to define '__setobj__'"
  end

  def method_missing(m, *args, &block)
    has = true
    target = __getobj__ { has = false }
    if has && target.respond_to?(m)
      target.__send__(m, *args, &block)
    elsif ::Kernel.method_defined?(m) || ::Kernel.private_method_defined?(m)
      ::Kernel.instance_method(m).bind_call(self, *args, &block)
    else
      super(m, *args, &block)
    end
  end
  ruby2_keywords :method_missing

  def respond_to_missing?(m, include_private)
    has = true
    target = __getobj__ { has = false }
    has && target.respond_to?(m, false)
  end

  # The methods that Kernel gives an object and that a delegator hands on.
  def to_s
    method_missing(:to_s)
  end

  def inspect
    method_missing(:inspect)
  end

  def !~(other)
    method_missing(:!~, other)
  end

  def ===(other)
    method_missing(:===, other)
  end

  def <=>(other)
    method_missing(:<=>, other)
  end

  def hash
    method_missing(:hash)
  end

  def ==(obj)
    return true if obj.equal?(self)
    __getobj__ == obj
  end

  def !=(obj)
    return false if obj.equal?(self)
    __getobj__ != obj
  end

  def eql?(obj)
    return true if obj.equal?(self)
    obj.eql?(__getobj__)
  end

  def !
    !__getobj__
  end

  def methods(all = true)
    __getobj__.methods(all) | super
  end

  def public_methods(all = true)
    __getobj__.public_methods(all) | super
  end

  def protected_methods(all = true)
    __getobj__.protected_methods(all) | super
  end

  def marshal_dump
    ivars = instance_variables.reject { |var| /\A@delegate_/.match?(var.to_s) }
    [:__v2__, ivars, ivars.map { |var| instance_variable_get(var) }, __getobj__]
  end

  def marshal_load(data)
    version, vars, values, obj = data
    if version == :__v2__
      vars.each_with_index { |var, i| instance_variable_set(var, values[i]) }
      __setobj__(obj)
    else
      __setobj__(data)
    end
  end

  def initialize_clone(obj, freeze: nil)
    __setobj__(obj.__getobj__.clone(freeze: freeze))
  end

  def initialize_dup(obj)
    __setobj__(obj.__getobj__.dup)
  end

  # Fluxpinel calls only initialize_copy for dup and for clone: the copy
  # gets a dup of the target.
  def initialize_copy(obj)
    __setobj__(obj.__getobj__.dup)
  end

  # Freezes the delegator and its target.
  def freeze
    __getobj__.freeze
    super()
  end

  # The public methods of a delegator class: its own and those of the
  # class that it stands for.
  def self.public_api
    public_instance_methods
  end

  # The private methods of Kernel go to method_missing, so a target with a
  # method of the name gets the call. This comes last in the class: a call
  # finds the methods above first.
  own = instance_methods(false) + private_instance_methods(false)
  (::Kernel.private_instance_methods - own).each do |m|
    undef_method(m) unless /\Ainitialize|\Arespond_to_missing\?\z|\Ainstance_variable_|\Aobject_id\z/.match?(m.to_s)
  end
end

# A delegator whose target is an instance variable.
#
#   class Stats < SimpleDelegator
#     def average = sum / size.to_f
#   end
#   Stats.new([1, 2, 3]).average
class SimpleDelegator < Delegator
  def __getobj__
    unless defined?(@delegate_sd_obj)
      return yield if defined?(yield)
      __raise__ ::ArgumentError, "not delegated"
    end
    @delegate_sd_obj
  end

  def __setobj__(obj)
    __raise__ ::ArgumentError, "cannot delegate to self" if equal?(obj)
    @delegate_sd_obj = obj
  end
end

# A class of delegators for the instances of superclass: each public method
# of superclass is a method of the answer, so a call does not go through
# method_missing.
#
#   class Tempfile < DelegateClass(File)
def DelegateClass(superclass, &block)
  klass = Class.new(Delegator)
  kept = Delegator.instance_methods | Delegator.private_instance_methods
  kept -= [:to_s, :inspect, :=~, :!~, :===, :<=>, :hash]
  names = superclass.instance_methods - kept
  protected_names = superclass.protected_instance_methods
  klass.class_eval do
    def __getobj__
      unless defined?(@delegate_dc_obj)
        return yield if defined?(yield)
        __raise__ ::ArgumentError, "not delegated"
      end
      @delegate_dc_obj
    end

    def __setobj__(obj)
      __raise__ ::ArgumentError, "cannot delegate to self" if equal?(obj)
      @delegate_dc_obj = obj
    end

    names.each do |name|
      define_method(name) do |*args, &blk|
        __getobj__.__send__(name, *args, &blk)
      end
      ruby2_keywords name
      protected name if protected_names.include?(name)
    end
  end
  klass.define_singleton_method(:public_instance_methods) do |all = true|
    super(all) | superclass.public_instance_methods
  end
  klass.define_singleton_method(:protected_instance_methods) do |all = true|
    super(all) | superclass.protected_instance_methods
  end
  klass.class_eval(&block) if block
  klass
end
