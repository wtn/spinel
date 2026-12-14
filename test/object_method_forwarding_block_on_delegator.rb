# An Object method that forwards its block (ActiveSupport's try) called on
# a SimpleDelegator, beside a respond_to? on it, runs.
require "delegate"

module Tryable
  def try!(*args, &b) = public_send(*args, &b)
end
class Object; include Tryable; end
class Delegator; include Tryable; end

d = SimpleDelegator.new("abc")
p d.try!(:size)
p d.respond_to?(:length)
