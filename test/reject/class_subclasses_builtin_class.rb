# Class#subclasses on a builtin class other than an exception class, named
# by a constant: CRuby lists the builtin classes under it, which the
# compiler does not know, so the call is refused at its line
# (docs/limitations.md). An exception class's list is supported.
# spinel: reject-unsupported: Class#subclasses of Object, a builtin class other than an exception class, is not supported
class Widget; end
p StandardError.subclasses.include?(ArgumentError)
p Object.subclasses.include?(Widget)
