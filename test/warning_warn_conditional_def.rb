# a def on the right of `and` that does not run leaves warn as it is
$stderr = $stdout
ARGV.size > 3 and def Warning.warn(message) = puts("own #{message}")
warn "a"
