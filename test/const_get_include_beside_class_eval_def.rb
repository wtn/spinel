# A receiverless const_get in a method of a module that an included hook
# extends, where the hook also defines a class method in a class_eval block
# and the module's other method calls it.
module AM
  class Validator
    def initialize(options = {})
      @options = options
    end
  end

  module Validations
    def self.included(base)
      base.extend(ClassMethods)
      base.class_eval do
        def self._validators
          @_validators ||= []
        end
      end
    end

    class PresenceValidator < Validator
    end

    module ClassMethods
      def validates(name)
        validator = const_get("#{name}Validator")
        validates_with(validator)
      rescue NameError
        puts "unknown #{name}"
      end

      def validates_with(*args)
        args.each do |klass|
          validator = klass.new({})
          _validators << validator
        end
      end
    end
  end
end

class Post
  include AM::Validations
  validates "Presence"
  validates "Missing"
end

p Post._validators.size
p Post._validators.first.class
