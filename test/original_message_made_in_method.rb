# respond_to?(:original_message) on a rescued exception, after a method call
# has defined the method and ahead of a later def
class Custom < RuntimeError; end
def make = Custom.class_eval { def original_message = 1 }
make
begin
  raise Custom
rescue => e
  p e.respond_to?(:original_message), e.respond_to?(:original_message, true)
end
class Custom
  def original_message = 2
end
begin
  raise Custom
rescue => e
  p e.respond_to?(:original_message), e.respond_to?(:original_message, true)
end
