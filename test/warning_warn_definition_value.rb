# A definition of the own Warning.warn inside an expression counts from its statement
$stderr = $stdout
warn "a"
p(def Warning.warn(message) = puts("own #{message.inspect}"))
warn "b"
