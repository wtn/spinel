# In a module that only main extends, a method that prints self or asks its text or class has main for it.
module Helpers
  def who = self.to_s
  def shown = self.inspect
  def kind = self.class
  def none? = self.nil?
  def with_block(&blk) = self.to_s + blk.call
  def said = "self is #{self}"
  def say = puts(self)
  def helper = "helped"
  def own = self.helper
  # (a self that goes elsewhere is still one that a call finds the module's methods on)
  def kept
    s = self
    s.helper
  end
  def me = self
  def through = me.helper
  def under = [1].map { self.helper }
end

extend Helpers

p who, shown, kind, none?
p with_block { "x" }
p said, own, kept, through, under
say

# A module_function, or an extend of the module by itself, gives the method the module for self too.
module Shared
  module_function
  def whose = self
  p whose
  def named = self.to_s
  p named
end
module Own
  extend self
  def owner = self
  p owner
  def titled = "#{self}"
  p titled
end
extend Shared
extend Own
