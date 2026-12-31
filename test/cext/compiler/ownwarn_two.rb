require_relative "ownwarn"

# category: goes to the live definition where it takes one
$stderr = $stdout
Warning[:deprecated] = true
def Warning.warn(message) = puts("1 #{message.sub(/^\S+:\d+: /, "").inspect}")
OwnWarn.warn("a")
OwnWarn.category_warn("b")
def Warning.warn(message, category: nil) = puts("2 #{message.sub(/^\S+:\d+: /, "").inspect} #{category.inspect}")
OwnWarn.warn("c")
OwnWarn.category_warn("d")
p global_variables.grep(/warn|own/)
