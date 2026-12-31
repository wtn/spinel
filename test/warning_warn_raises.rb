class Deprecated < StandardError
end
module Warning
  def self.warn(message, category: nil)
    raise Deprecated, message if category == :deprecated
    super
  end
end
Warning[:deprecated] = true
$stderr = $stdout
begin
  warn "old", category: :deprecated
rescue Deprecated => e
  p e.message
end
warn "fine"
