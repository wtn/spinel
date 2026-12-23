# a visibility word with a splat, which the method tables do not read, leaves
# a respond_to? with a second argument to the builtin
class StandardError
  def spread = 1
  private(*[:spread])
end
begin
  raise "x"
rescue => e
  p e.respond_to?(:spread, nil), e.respond_to?(:spread, false)
end
