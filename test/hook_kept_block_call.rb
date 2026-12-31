# A block a module keeps and its hook runs in an includer may call what only
# the includer answers. The kept Proc itself has the module as self, where the
# same call raises.
module Concern
  def self.extended(base) = base.instance_variable_set(:@_dependencies, [])
  def append_features(base)
    if base.instance_variable_defined?(:@_dependencies)
      base.instance_variable_get(:@_dependencies) << self
      false
    else
      return false if base < self
      @_dependencies.each { |dep| base.include dep }
      super
      base.extend const_get(:ClassMethods) if const_defined?(:ClassMethods)
      base.class_eval(&@_included_block) if instance_variable_defined?(:@_included_block)
    end
  end
  def included(base = nil, &block)
    if base.nil?
      @_included_block = block
    else
      super
    end
  end
end

module Attr
  extend Concern
  module ClassMethods
    def app = @app
    def app=(x)
      @app = x
    end
    def has(a, b) = p([self, a, b])
  end
  included do
    self.app = "local"
    has 1, 2
    self.has(3, 4)
    seen = 5
    has seen, p(6)
  end
end
class A; include Attr; end
class B; include Attr; end
p A.app, B.app

module Kept
  def self.append_features(base)
    super
    base.class_eval(&@blk)
  end
  def self.keep(&b) = @blk = b
  def self.blk = @blk
  keep { has p(1) }
end
class C; def self.has(x) = p([:C, x]); include Kept; end
class D; def self.has(x) = p([:D, x]); include Kept; end
begin
  Kept.blk.call
rescue NoMethodError => e
  p e.message, e.name
end

module Bare
  def self.append_features(base)
    super
    base.class_eval(&@blk)
  end
  def self.keep(&b) = @blk = b
  def self.blk = @blk
  keep { p "bare"; setup }
end
class E; def self.setup = p(:E); include Bare; end
begin
  Bare.blk.call
rescue NameError => e
  p e.class, e.message
end

module Missing
  def self.append_features(base)
    super
    base.class_eval(&@blk)
  end
  def self.method_missing(name, *args) = p([:missing, name, args])
  def self.keep(&b) = @blk = b
  def self.blk = @blk
  keep { has 1 }
end
class F; def self.has(x) = p([:F, x]); include Missing; end
Missing.blk.call
