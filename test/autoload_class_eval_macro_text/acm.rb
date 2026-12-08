module Acm
  autoload :Cache, "acm/cache"
  def self.cache = Cache.new.kind
end
