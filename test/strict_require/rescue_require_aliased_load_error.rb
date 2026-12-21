# Refused under --strict-require: Alias is Gem, so M includes Gem, its
# rescue finds Gem::LoadError and the missing require may raise past it.
module Gem
  class LoadError < ::LoadError; end
end
Alias = Gem
module M
  include Alias
  def self.available?
    require "spinel_missing_library_for_rescue"
    true
  rescue LoadError
    false
  end
end
p M.available?
