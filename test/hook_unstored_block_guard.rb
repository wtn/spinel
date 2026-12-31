# A feature hook that runs a stored block `if @blk`, where nothing stores one,
# still runs its other statements. A stored block runs under the same guard.
module Plain
  def self.append_features(base)
    super
    base.extend(CM)
    base.class_eval(&@blk) if @blk
    base.extend(Other) unless @blk
  end
  module CM; attr_accessor :app; end
  module Other; def other = 2; end
end

module Kept
  def self.keep(&b) = @blk = b
  keep { def kept = 3 }
  def self.append_features(base)
    super
    base.class_eval(&@blk) if @blk
  end
end

module Concern
  def included(base = nil, &blk)
    if base.nil?
      @blk = blk
    else
      super
    end
  end
  def append_features(base)
    super
    base.extend(const_get(:ClassMethods)) if const_defined?(:ClassMethods)
    base.class_eval(&@blk) if @blk
  end
end

module Quiet
  extend Concern
  module ClassMethods; def quiet = 4; end
end

class A; include Plain; end
class B; include Kept; end
class C; include Quiet; end
A.app = "x"
p A.app, A.other
p B.new.kept
p C.quiet
