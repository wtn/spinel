# Refused under --strict-require: M includes Lib, so its rescue finds
# Lib::LoadError and the missing require may raise past it.
module Lib
  class LoadError < ::LoadError; end
end
module M
  include Lib
  def self.available?
    require "spinel_missing_library_for_rescue"
    true
  rescue LoadError
    false
  end
end
p M.available?
