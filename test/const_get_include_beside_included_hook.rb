# A const_get with an implicit self in a method of a module that an
# `included` hook extends into the class reads the constants of the
# class's include. The hook's own extend runs at the include statement,
# before the call.
module ActiveModel
  module Validations
    class PresenceValidator; end

    def self.included(base)
      base.extend ClassMethods
    end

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
  end
end

class Person
  include ActiveModel::Validations
end

Person.validates(:presence, :nope)

class Student < Person; end
Student.validates(:presence)

# A hook that includes a second module with a computed send: its constants
# are found too.
module Extra
  class ExtraValidator; end
end

module Wide
  module Finder
    def find(key) = const_get(key)
  end

  def self.included(base)
    base.extend Finder
    base.send(:include, Extra)
  end
end

def poke(object, name) = object.public_send(name)

class Account
  include Wide
end

poke(Account, :to_s)
p Account.find(:ExtraValidator)
