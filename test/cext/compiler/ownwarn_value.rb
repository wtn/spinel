require_relative "ownwarn"

# A definition inside an expression counts from its statement
$stderr = $stdout
p(def Warning.warn(message, category: nil) = puts("own #{message.sub(/^\S+:\d+: /, "").inspect}"))
OwnWarn.warn("a")
x = Warning.define_singleton_method(:warn) { |message, category: nil| puts "last #{message.sub(/^\S+:\d+: /, "").inspect}" }
OwnWarn.warn("b")
p x
