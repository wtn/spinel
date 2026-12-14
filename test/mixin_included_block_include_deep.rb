# A concern mixed in from the included block of a concern three deep: each block runs as the including class's,
# so the class gets all three, and the concerns do not include each other.
module Concern
  class MultipleIncludedBlocks < StandardError
    def initialize
      super "Cannot define multiple 'included' blocks for a Concern"
    end
  end

  def self.extended(base)
    base.instance_variable_set(:@_dependencies, [])
  end

  def append_features(base)
    if base.instance_variable_defined?(:@_dependencies)
      base.instance_variable_get(:@_dependencies) << self
      false
    else
      return false if base < self
      @_dependencies.each { |dep| base.include(dep) }
      super
      base.extend const_get(:ClassMethods) if const_defined?(:ClassMethods)
      base.class_eval(&@_included_block) if instance_variable_defined?(:@_included_block)
    end
  end

  def included(base = nil, &block)
    if base.nil?
      if instance_variable_defined?(:@_included_block)
        raise MultipleIncludedBlocks
      else
        @_included_block = block
      end
    else
      super
    end
  end
end
module A; extend Concern; def a = :a; end
module B; extend Concern; included do; include A; end; def b = a; end
module C; extend Concern; included do; include B; end; def c = b; end
class K; include C; end
p K.new.c, K.include?(A), K.include?(B), C.include?(B), B.include?(A)
