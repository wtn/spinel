require "json"
require "socket"
[Errno::ECONNREFUSED, Errno::ENOENT, JSON::ParserError, IO::TimeoutError, Math::DomainError, Encoding::CompatibilityError, RuntimeError, SystemCallError, KeyError, StopIteration, JSON::GeneratorError, IO::EAGAINWaitReadable, Encoding::UndefinedConversionError].each do |k|
  p [k, k.respond_to?(:exception), k.respond_to?(:new), k.respond_to?(:to_tty?), k.respond_to?(:message), k.respond_to?(:nope)]
  p [k.method_defined?(:message), k.method_defined?(:full_message), k.method_defined?(:backtrace)]
end
[Errno::ECONNREFUSED.new, JSON::ParserError.new("x"), IO::TimeoutError.new, Math::DomainError.new, Encoding::CompatibilityError.new].each do |e|
  p [e.class, e.respond_to?(:message), e.respond_to?(:full_message), e.respond_to?(:backtrace), e.respond_to?(:exception), e.respond_to?(:errno), e.respond_to?(:nope)]
end
ks = [Errno::ECONNREFUSED, JSON::ParserError, IO::TimeoutError, Math::DomainError, Encoding::CompatibilityError, String]
ks.each { |k| p k.respond_to?(:exception) }

p Errno::ECONNREFUSED.respond_to?(:exception), JSON::ParserError.respond_to?(:to_tty?), Math::DomainError.respond_to?(:nope)
p IO::TimeoutError.method_defined?(:message), Encoding::CompatibilityError.method_defined?(:backtrace), Errno::ENOENT.method_defined?(:errno)
p Errno::ENOENT.public_method_defined?(:full_message)
p Errno::ENOENT.private_method_defined?(:initialize)
p JSON::NestingError.respond_to?(:exception), Errno::EWOULDBLOCK.method_defined?(:errno), IO::EAGAINWaitReadable.method_defined?(:errno)

# the methods the class adds to the class above
p JSON::ParserError.method_defined?(:line), JSON::NestingError.public_method_defined?(:column)
p Encoding::UndefinedConversionError.method_defined?(:error_char), Encoding::UndefinedConversionError.public_method_defined?(:source_encoding)
p Encoding::InvalidByteSequenceError.method_defined?(:readagain_bytes), Socket::ResolutionError.method_defined?(:error_code)
[[JSON::ParserError, :line], [Encoding::InvalidByteSequenceError, :error_bytes], [Errno::ENOENT, :nope]].each do |k, m|
  p [k.method_defined?(m), JSON::ParserError.new("x").respond_to?(m)]
end
class BadInput < JSON::ParserError; end
p BadInput.method_defined?(:column), BadInput.method_defined?(:message)
