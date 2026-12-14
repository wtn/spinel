require_relative "ext_cycle"

class Dt
  def to_s = "core"
  alias_method :iso8601, :to_s
  alias_method :xmlschema, :iso8601
end
