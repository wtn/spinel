# A module's included hook that extends its base, in a program with a
# send of a name the run gives inside a module nothing includes. The
# module's instance methods never run, so the send is no way into the
# hook, and the program compiles: before, any mixin hook opened every
# class, and a call of `include?` (here through `alias key? include?`)
# reached the unmixed module's method and its send.

module Inflector
  @instances = { en: :rules }

  def self.inflections(locale)
    [locale].each do |k|
      return @instances[k] if @instances.key?(k)
    end
  end
end

p Inflector.inflections(:en)

module Conversion
  def self.included(base)
    base.extend(ClassMethods)
  end

  module ClassMethods
    def param_delimiter = "-"
  end
end

class Errors
  include Enumerable
  alias key? include?
  def each = yield(:a)
end

module Clusivity
  def include?(record, value)
    members.public_send(inclusion_method(members), value) if value.is_a?(Array)
  end
end

class Contact
  include Conversion
end

p Contact.param_delimiter
p Clusivity.instance_methods(false)
