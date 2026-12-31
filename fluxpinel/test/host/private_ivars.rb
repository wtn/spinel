# A field `@__sp_...` of an object of the kernel (test/kernel/app.rb): a method that
# the script adds reads it, and no list has it. Only make test-host runs this file.

s = FxKernel.sealed(1, 2)
p s.instance_variables, s.x
puts s.inspect.sub(/0x\h+/, "X")
p s.instance_variable_get(:@__sp_x), s.instance_variable_defined?(:@__sp_x)
class FxKernel::Sealed
  def peek = @__sp_x
  def poke = @__sp_x = 1
  def memo = @__sp_memo ||= 7
end
p s.peek, s.memo, s.memo, s.instance_variables
puts s.inspect.sub(/0x\h+/, "X")
begin
  s.poke
rescue NotImplementedError => e
  p e.message
end
begin
  Marshal.dump(s)
rescue TypeError => e
  p e.message
end
