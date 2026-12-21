# warn(msg, uplevel: n) whose first message is an Integer or a Float that
# can be nil: nil prints the prefix with an empty message, as CRuby does,
# and the Integer or Float prints as text.
def message(flag) = flag ? 1 : nil
def fmessage(flag) = flag ? 1.5 : nil
def report(flag) = warn(message(flag), uplevel: 1)
def freport(flag) = warn(fmessage(flag), "next", uplevel: 1)
report(true)
report(false)
freport(true)
freport(false)
puts "done"
