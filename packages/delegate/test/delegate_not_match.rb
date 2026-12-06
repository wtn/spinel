# !~ through a Delegator is the target's !~: its own, !(target =~ obj), or a raise for a target with no =~
require "delegate"

def t(l); puts "#{l}: #{yield.inspect}"; rescue Exception => e; puts "#{l}: #{e.class} #{e.message[0, 80]}"; end

class Foo
  def =~(o) = 7
end

class Bar
end

class Own
  def !~(o) = :own
end


s = SimpleDelegator.new("ab")
t("str hit") { s !~ /a/ }
t("str miss") { s !~ /z/ }
t("user =~") { SimpleDelegator.new(Foo.new) !~ 1 }
t("no =~ (Bar)") { SimpleDelegator.new(Bar.new) !~ 1 }
t("no =~ (Integer)") { SimpleDelegator.new(3) !~ 1 }
t("no =~ (Array)") { SimpleDelegator.new([3, 1]) !~ /x/ }
t("no =~ (true)") { SimpleDelegator.new(true) !~ /x/ }
t("no =~ (false)") { SimpleDelegator.new(false) !~ /x/ }
t("nil =~") { SimpleDelegator.new(nil) !~ /x/ }
t("symbol") { SimpleDelegator.new(:ab) !~ /a/ }
t("string operand") { SimpleDelegator.new("ab") !~ "a" }
t("symbol, string operand") { SimpleDelegator.new(:ab) !~ "a" }
t("own !~") { SimpleDelegator.new(Own.new) !~ 1 }
