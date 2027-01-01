# A Method read out of a container, called with [] or through curry, beside a direct call that types the parameter.
class Desk
  def note(o) = [o, 1]
  def pair(a, b = 2, *c, k: 3) = [a, b, c, k]
  def add(list) = list << 5
end

d = Desk.new
p d.note(true), d.pair(1, 2), d.add([1])
h = { note: d.method(:note), pair: d.method(:pair), add: d.method(:add), proc: d.method(:note).to_proc }

p h[:note].call([]), h[:note] === [], h[:note].(([]))
p h[:note].curry["s"], h[:note].curry[[]], h[:proc].curry[2.5]
p h[:pair].call([], []), h[:pair].curry["s"], h[:pair].curry["s", :t]

def handed(f) = f
p handed(d.method(:add).to_proc).call([])
p handed(d.method(:note)).curry[nil]
@kept = d.method(:note)
p @kept.call({}), @kept === []
steps = %w[a b].map(&h[:note].curry)
p steps, d.note(false), d.add([2])
