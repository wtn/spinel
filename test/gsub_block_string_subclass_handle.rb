# A block gsub on a value that may be a String subclass with its own gsub,
# answered by a method that returns a String or passed to a String parameter

class Buf < String
  def gsub(*, **, &block)
    if block
      to_str.gsub(*, **) { |*params| block.call(*params) }
    else
      to_str.gsub(*, **)
    end
  end

  def to_s
    self
  end
end

ESCAPE = { "&" => "&amp;", "<" => "&lt;" }

def esc(s) = s.to_s.gsub(/[&<]/) { |c| ESCAPE[c] }

def shout(text)
  text.upcase
end

def interpolate(s, values)
  shout(s.to_s.gsub(/%\{(\w+)\}/) { |m| values[m[2..-2].to_sym].to_s })
end

p esc("a&b<c")
p esc(Buf.new("x&y"))
p interpolate("hi %{name}", { name: "ann" })
p interpolate(Buf.new("%{n} items"), { n: 3 })
