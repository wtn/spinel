# File.dirname(path, level) leaves out that many names.
def t
  p yield
rescue ArgumentError, TypeError => e
  puts "#{e.class}: #{e.message}"
end

[["/a/b/c/d", 2], ["a/b", 0], ["a/b", 9], ["/a", 3], ["a//b//c", 2], ["", 2], ["a/b/c", 1], ["a/b/c", 1.9]].each do |path, n|
  t { File.dirname(path, n) }
end
t { File.dirname("a", -1) }
t { File.dirname("a", "b") }
t { File.dirname("a", nil) }
t { File.dirname }
t { File.dirname("a", 1, 2) }
p File.method(:dirname).call("a/b/c", 2), File.send(:dirname, "a/b/c", 2)
