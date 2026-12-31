def Warning.warn(m, category: nil) = puts("own #{m.inspect} #{category.inspect}")
class A
  def warn(m, **k)
    super("A " + m, **k)
  end
  def go
    warn("x")
    warn("y", category: :experimental)
  end
end
A.new.go
