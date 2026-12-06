# A const_get with an implicit self in a method of a module that classes
# extend in their bodies (Active Model's `validates`, called from methods,
# a block and a subclass) reads the constants of the class's include. The
# window of the method starts at the earliest extend of the module into
# the receiver's class or a class above it, so the mixins written ahead of
# it have run, and an extend does not change what const_get finds.
module Validations
  class PresenceValidator; end
  module HelperMethods; end

  module ClassMethods
    def validates(*keys)
      keys.each do |key|
        name = "#{key.to_s.capitalize}Validator"
        begin
          p const_get(name)
        rescue NameError
          p [:unknown, name]
        end
      end
    end
  end

  def self.included(base)
    base.extend ClassMethods
  end
end

module Naming; end
module Translation; end

def poke(object, name) = object.public_send(name)
poke(Object.new, :to_s)

class Person
  include Validations
  extend Validations::HelperMethods
  extend Naming
  extend Translation
end

class Child < Person; end

class Topic
  include Validations
  extend Naming
end

def check(klass) = klass.validates(:presence, :nope)

check(Person)
check(Child)
check(Topic)
[Person, Topic].each { |klass| klass.validates(:presence) }
