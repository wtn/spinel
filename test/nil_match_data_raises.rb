# `$~` is nil after a failed match, and nil has none of MatchData's methods.
def check
  p yield
rescue NoMethodError => e
  puts e.message
end

"a" =~ /z/
check { $~[0] }
check { $~[1] }
check { $~[-1] }
check { $~[:n] }
check { $~[0, 1] }
check { $~[ARGV.size] }
check { $~[[0, "n"][ARGV.size]] }
check { $~.pre_match }
check { $~.captures }
check { $~.names }
check { $~.named_captures }
check { $~.size }
check { $~.length }
check { $~.begin(0) }
check { $~.end(0) }
check { $~.offset(0) }
check { $~.string }
check { $~.regexp }
check { $~.values_at(0) }
check { Regexp.last_match[0] }
check { $~.to_a }
check { $~.to_s }
check { $~.inspect }
check { $~.nil? }
check { $~&.pre_match }
check { [$1, $&, Regexp.last_match(0)] }

"abc" =~ /(?<n>b)/
check { $~[0] }
check { $~[:n] }
check { $~[ARGV.size] }
check { [$~.pre_match, $~.captures, $~.size, $~.begin(0), $~.values_at(1)] }
