# Regexp#=== matches Strings and Symbols: a Regexp does not match itself.
case /s/ when /s/ then p :no else p :literal end
r = /s/
case r when r then p :no else p :local end
case r when /q/, Regexp then p :class end
def pattern(x) = x ? /a/ : nil
case pattern(1) when pattern(1) then p :no else p :value end
case pattern(nil) when pattern(nil) then p :nil end
case pattern(1) when pattern(nil) then p :no else p :other end
[/s/, "s", :s].each { |x| case x when /s/ then p :match else p :none end }
"s" =~ /s/
case r when /s/ then p :no else p $~ end
