# A module's included hook that extends its base, in a program with sends
# of a name the run gives on values that may be classes or modules.

module Plugin
  def self.included(base)
    base.extend ClassMethods
  end

  module ClassMethods
    def hello = :hello
  end
end

module Logged
  def self.extended(base)
    puts "Logged extended #{base}"
  end
end

class Host
  include Plugin
  extend Logged
end

class MethodCall
  def initialize(name) = @name = name
  def make_lambda = lambda { |target, &block| target.send(@name, &block) }
end

class ObjectCall
  def initialize(obj, name) = (@obj = obj; @name = name)
  def make_lambda = lambda { |target, &block| @obj.send(@name, target, &block) }
end

def build(filter) = filter.is_a?(Symbol) ? MethodCall.new(filter) : ObjectCall.new(filter, :before)

class Audit
  def before(target) = "audit #{target.class}"
end

p Host.hello
p build(:hello).make_lambda.call(Host)
p build(Audit.new).make_lambda.call(Host.new)

name = [:included, :equal?].first
begin
  Object.new.send(name, 1)
rescue NoMethodError => e
  puts e.message
end

hook = [:extended, :equal?].first
Logged.send(hook, Audit)
