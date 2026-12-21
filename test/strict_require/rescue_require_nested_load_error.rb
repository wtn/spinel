# Refused under --strict-require: a rescue inside module Gem finds
# Gem::LoadError, so the missing require may raise past it.
p Gem.win_platform?
module Gem
  module M
    def self.available?
      require "spinel_missing_library_for_rescue"
      true
    rescue LoadError
      false
    end
  end
end
p Gem::M.available?
