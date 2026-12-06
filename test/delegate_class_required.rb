# Active Support's DelegateClass and ClassDelegator in a required file, as
# active_support/delegation.rb is loaded: its block locals are renamed by
# where the file sits, and the definition is still read as Class.new(Base)
require_relative "delegate_class_required_lib/delegation"

class Pt
  def initialize(x) = @x = x
  def x = @x
  def twice = @x * 2
end

class Wrap < ActiveSupport::Delegation::DelegateClass(Pt)
  def initialize(o) = super(o)
end

w = Wrap.new(Pt.new(3))
p w.x, w.twice, w.respond_to?(:x), w.respond_to?(:nope)
p w.is_a?(Delegator), w.__getobj__.x
