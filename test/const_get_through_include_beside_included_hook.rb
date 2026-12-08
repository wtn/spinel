# A const_get on a class reads a constant of a module the class includes,
# in a program where that module's `included` hook extends the class: the
# hook runs only from an include, so a call elsewhere cannot run it and the
# include stands before the call.
module Validations
  def self.included(base) = base.extend(ClassMethods)

  class PresenceValidator; end
  class LengthValidator; end

  module ClassMethods
    def validates(**opts)
      opts.each_key do |k|
        p const_get("#{k.to_s.capitalize}Validator")
      end
    end

    def find_literal = p(const_get(:PresenceValidator))
  end
end

class Post
  include Validations
  validates presence: true, length: 3
  find_literal
end

class Comment
  include Validations
  class PresenceValidator; end
  validates presence: true
end
