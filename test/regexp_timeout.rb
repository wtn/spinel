# Regexp.timeout answers what Regexp.timeout= was given, as a Float.
def t
  p yield
rescue ArgumentError, TypeError => e
  p [e.class, e.message]
end
t { Regexp.timeout }
t { Regexp.timeout = 1 }
t { Regexp.timeout }
t { Regexp.timeout = 2.5; Regexp.timeout }
t { Regexp.timeout = Rational(1, 4); Regexp.timeout }
t { Regexp.timeout = 0 }
t { Regexp.timeout = -1 }
t { Regexp.timeout = "1" }
t { Regexp.timeout }
t { Regexp.timeout = 1e-12; Regexp.timeout }
t { Regexp.timeout = 3; Regexp.send(:timeout) }
t { Regexp.timeout = nil; Regexp.timeout }
t { Regexp.send(:timeout=) }
t { Regexp.send(:timeout, 1) }
t { Regexp.send(:timeout=, 1, 2) }
t { Regexp.timeout }
a = [5]
t { Regexp.send(:timeout=, *a); Regexp.timeout }
t { Regexp.public_send(:timeout=, *[6]); Regexp.timeout }
t { Regexp.send(:timeout=, *[]) }
t { Regexp.send(:timeout=, *[1, 2]) }
t { Regexp.send(:timeout=, *a, 2) }
t { Regexp.send(:timeout, *[]) }
t { Regexp.send(:timeout, *a) }
