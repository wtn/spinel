# A feature hook that includes another module through send, one with no
# hook of its own, still expands.

module Plain; def hi = :hi; end
module Other
  def self.append_features(base)
    super
    base.send(:include, Plain)
  end
end
class K; include Other; end
p K.new.hi
