$stderr = $stdout
class << Warning
  alias old_warn warn
  def warn(m, category: nil)
    old_warn("[" + m, category: category)
  end
end
warn "x"
warn "y", category: :experimental
Warning.warn("z\n", category: :deprecated)
