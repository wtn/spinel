require "stringio"
def capture
  old, $stderr = $stderr, StringIO.new
  yield
  $stderr.string
ensure
  $stderr = old
end
p capture { Warning.warn("a\n"); Warning.warn("b\n", category: :experimental); Warning.warn("c\n", category: :deprecated) }
p capture { warn "d"; Warning.warn("e") }
