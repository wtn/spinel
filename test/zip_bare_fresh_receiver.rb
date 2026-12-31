# spinel: gc-stress
# A bare zip on a boxed receiver that only the call holds: a method's fresh Array, Hash, Range or File
def list = [["b" * 3, "a" * 2, "c" * 2], 1].first
def pairs = [{ "k" * 2 => "v" * 2, "j" * 2 => "w" * 2 }, 1].first
def span = [("a" * 1).."c", 1].first
def lines = [File.open(__FILE__), 1].first

2.times do
  p list.zip
  p pairs.zip
  p span.zip
  p lines.zip.first
  z = list.zip
  kept = "d" * 3
  p z, kept
end
