# A program's own DelegateClass, Active Support's
# (ActiveSupport::Delegation.DelegateClass, copied from activesupport's
# delegation.rb with its ClassDelegator), as a superclass, in a constant
# write, with a block, as a top-level local and written as Mod.DelegateClass(K):
# the class below is a Delegator subclass, and a call of the target's method
# calls method_missing, which calls the method on __getobj__
require "delegate"
require "set"

module ActiveSupport
  module Delegation
      class ClassDelegator < ::Delegator
        attr_reader :delegate_dc_obj
        alias_method :__getobj__, :delegate_dc_obj
        undef_method :delegate_dc_obj

        def initialize(delegated_obj)
          @delegate_dc_obj = delegated_obj
        end

        def __setobj__(obj)
          __raise__ ::ArgumentError, "cannot delegate to self" if equal?(obj)
          @delegate_dc_obj = obj
        end
      end

    class << self
        def DelegateClass(superclass, &block)
          klass = Class.new(ClassDelegator)

          ignores = [*::Delegator.public_api, :to_s, :inspect, :=~, :!~, :===]
          protected_instance_methods = superclass.protected_instance_methods - ignores
          public_instance_methods = superclass.public_instance_methods - ignores
          delegated_methods = public_instance_methods + protected_instance_methods

          method_def = []

          delegated_methods.each do |method_name|
            if method_name.match?(/\A[a-zA-Z]\w+[!?]?\z/)
              parameters = superclass.instance_method(method_name).parameters

              signature = if parameters.empty?
                ""
              elsif parameters.all? { |type, _name| type == :req || type == :keyreq || type == :block }
                anonymous = 0
                parameters.map do |type, name|
                  case type
                  when :req
                    name || "__anonymous_arg_#{anonymous += 1}"
                  when :keyreq
                    "#{name}:"
                  when :block
                    if name == :&
                      name
                    else
                      "&#{name}"
                    end
                  end
                end.join(", ")
              else
                "..."
              end

              # Methods that yield to an implicit block do not list a `:block`
              # parameter, so forward an anonymous block to them too. The `...`
              # signature already forwards the block.
              forwards_implicit_block = signature != "..." && parameters.none? { |type, _name| type == :block }

              if forwards_implicit_block
                signature = signature.empty? ? "&" : "#{signature}, &"
              end

              method_def <<
                "def #{method_name}(#{signature})" <<
                "  __getobj__.#{method_name}(#{signature})" <<
                "end"
            else
              method_def <<
                "def #{method_name}(...)" <<
                "  __getobj__.send(#{method_name.inspect}, ...)" <<
                "end"
            end
          end

          location = caller_locations(1, 1).first
          file, line = location.path, location.lineno
          klass.module_eval(method_def.join(";"), file, line)

          klass.class_eval(&block) if block
          klass
        end
    end
  end
end

DC = ActiveSupport::Delegation

class Pt
  def initialize(x) = @x = x
  def x = @x
  def twice = @x * 2
  def to_s = "Pt(#{@x})"
  def add(a, b = 1, *r, k: 2, &blk) = [@x, a, b, r, k]
end

class Wrap < DC.DelegateClass(Pt)
  def initialize(o) = super(o)
  def twice = super + 1
  def label = "w#{x}"
end

Plain = DC.DelegateClass(Pt) do
  def initialize(o) = super(o)
  def plus(n) = x + n
end

class Outer < DC::DelegateClass(String)
  def initialize(s) = super(s)
  def shout = upcase + "!"
end

k = DC.DelegateClass(Pt)
local = k.new(Pt.new(8))

w = Wrap.new(Pt.new(3))
p w.x, w.twice, w.label, w.respond_to?(:x), w.respond_to?(:nope)
p w.add(1), w.add(1, 5, 6, k: 7)
puts w
pl = Plain.new(Pt.new(4))
p pl.x, pl.plus(1)
o = Outer.new("abc")
p o.size, o.shout, o.upcase
i = Wrap.new(Pt.new(5))
p i.x, i.__getobj__.twice
i.__setobj__(Pt.new(6))
p i.x
p w.is_a?(Delegator)
p local.x
