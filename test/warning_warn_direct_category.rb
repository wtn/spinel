$stderr = $stdout
def tail(c) = Warning.warn("tail #{c.inspect}\n", category: c)
def short(category) = Warning.warn("short\n", category:)
p tail(:experimental), tail(:deprecated), tail(nil)
short(:experimental)
short(:performance)
%w[a b].each { |s| Warning.warn(s + "\n", category: :experimental) }
r = [1, 2].map { |i| Warning.warn("#{i}\n", category: i == 1 ? :experimental : :deprecated) }
p r
opts = { category: :deprecated }
Warning.warn("o\n", **opts)
Warning.warn("e\n", **{})
::Warning.warn("root\n", category: :experimental)
x = if ARGV.empty? then Warning.warn("if\n", category: :experimental) else 1 end
p x
Warning.warn("m\n", category: :experimental) if ARGV.empty?
module Other
  module Warning
    def self.warn(m, category: nil) = puts("other #{m} #{category.inspect}")
  end
  Warning.warn("z", category: :deprecated)
end
$stderr = $stdout
begin
  Warning.warn("x\n", category: :nope)
rescue ArgumentError => e
  p e.message
end
begin
  Warning.warn("x\n", category: "deprecated")
rescue TypeError => e
  p e.message
end
Warning[:deprecated] = false
[[3, { category: :deprecated }], ["a", { category: "deprecated" }], ["a", { uplevel: 0 }]].each do |message, opts|
  Warning.warn(message, **opts)
rescue ArgumentError, TypeError => e
  puts e.class
end
