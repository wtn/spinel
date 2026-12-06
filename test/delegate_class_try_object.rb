# Active Support's DelegateClass beside its Tryable included into Object only
# (the overlay form of try.rb): the program compiles and Tryable's computed
# respond_to? does not reach the DelegateClass definition, which is dead
# once every call of it is lowered.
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




module ActiveSupport
  module Tryable # :nodoc:
    def try(*args, **kwargs, &block)
      if args.empty? && kwargs.empty? && block_given?
        if block.arity == 0
          instance_eval(&block)
        else
          yield self
        end
      elsif respond_to?(args.first)
        public_send(*args, **kwargs, &block)
      end
    end

    def try!(*args, **kwargs, &block)
      if args.empty? && kwargs.empty? && block_given?
        if block.arity == 0
          instance_eval(&block)
        else
          yield self
        end
      else
        public_send(*args, **kwargs, &block)
      end
    end
  end
end

class Object
  include ActiveSupport::Tryable

end


class NilClass
  def try(*, &)
    nil
  end

  def try!(*, &)
    nil
  end
end

class Pt
  def initialize(x) = @x = x
  def x = @x
  def twice = @x * 2
end

class Wrap < DC.DelegateClass(Pt)
  def initialize(o) = super(o)
end

Plain = DC.DelegateClass(Pt) do
  def initialize(o) = super(o)
end

w = Wrap.new(Pt.new(3))
p w.x, w.respond_to?(:x)
q = Plain.new(Pt.new(4))
p q.x, q.twice
p Pt.new(5).try(:twice), nil.try(:x)
p Pt.new(5).try { |o| o.x }
