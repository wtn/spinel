# Class#subclasses of a builtin exception class: the program's classes
# directly under it, newest first, then the builtin classes under it in
# the order CRuby lists them. A library's class is listed once the
# program requires the library. Program classes are listed newest first
# too. (Exception, ArgumentError, RuntimeError and LoadError are left out:
# rubygems adds classes under them.)
require "json"

class Shape; end
class Circle < Shape; end
class Square < Shape; end

class AppError < StandardError; end
class ConfigError < StandardError; end
class MissingKey < KeyError; end

module Billing
  class ChargeError < IOError; end
end

class StandardError
  def tagged = "tagged #{self.class}"
end
class LateError < StandardError; end

p Shape.subclasses
p StandardError.subclasses
p IndexError.subclasses
p KeyError.subclasses
p IOError.subclasses
p ScriptError.subclasses
p JSON::JSONError.subclasses
p Math::DomainError.subclasses
p AppError.subclasses

# the same answers on a class value no constant names at the call
klasses = [Shape, StandardError, IndexError, IOError, ZeroDivisionError]
klasses.each { |k| p k.subclasses }
p StandardError.subclasses.first.new("x").tagged
