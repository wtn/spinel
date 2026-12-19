# Refused under --strict-require: Object's own LoadError is the one a rescue in a
# module body finds, so the missing require may raise past it.
class Object
  LoadError = Class.new(StandardError)
end
module M
  def self.available?
    require "spinel_missing_library_for_rescue"
    true
  rescue LoadError
    false
  end
end
p M.available?
