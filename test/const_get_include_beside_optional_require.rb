# A require of a gem that is not there, written where the program expects it
# to fail (under a rescue that names LoadError, or an `unless defined?`), is
# no file left unread: a const_get through a written include finds the
# mixin's constant, as in CRuby with the gem absent.
module Cm
  def validates(key) = const_get("#{key.to_s.capitalize}Validator")
end

module Vs
  class PresenceValidator
    def self.tag = "presence"
  end
end

class Person
  include Vs
  extend Cm
end

begin
  require "optional_gem_that_is_not_installed"
rescue LoadError => e
  puts "no gem: #{e.path}"
end

begin
  require "another_optional_gem_not_installed"
rescue ScriptError, ArgumentError
  puts "no second gem"
end

require "third_optional_gem_not_installed" unless defined?(String)

puts Person.validates(:presence).tag
puts Person.const_get(:PresenceValidator).tag
