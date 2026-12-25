# respond_to?(:original_message) on a rescued exception, asked before a later
# class body defines the method or changes its visibility
class Custom < RuntimeError; end
class Sub < Custom; end
class Early < RuntimeError
  def original_message = 0
end
class Hidden < RuntimeError
  private def original_message = 0
end

begin
  raise Custom
rescue => e
  p e.respond_to?(:original_message), e.respond_to?(:original_message, true)
  p e.respond_to?(:original_message) ? e.original_message : :none
end
[Custom, Sub, Early, Hidden, KeyError].each do |k|
  raise k
rescue => e
  p [k, e.respond_to?(:original_message), e.respond_to?(:original_message, false), e.respond_to?(:original_message, true)]
end

class Custom
  def original_message = 1
end
class Early
  private :original_message
end
class Hidden
  public :original_message
end
[Custom, Sub, Early, Hidden, KeyError].each do |k|
  raise k
rescue => e
  p [k, e.respond_to?(:original_message), e.respond_to?(:original_message, false), e.respond_to?(:original_message, true)]
end

begin
  raise IOError
rescue => e
  p e.respond_to?(:original_message), e.respond_to?(:original_message, true)
end
class StandardError
  def original_message = 2
end
begin
  raise IOError
rescue => e
  p e.respond_to?(:original_message), e.respond_to?(:original_message, true)
end
