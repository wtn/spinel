# respond_to? in a condition asks an Integer or Float that holds nil as nil
def ask(s)
  if s.respond_to?(:succ) then p s.succ else p :no end
end
ask(1)
ask(nil)

def ask_float(s)
  return p(:no) unless s.respond_to?(:-@)
  p(-s)
end
ask_float(1.5)
ask_float(nil)

def ask_local(x)
  s = x
  p(s.respond_to?(:abs) ? s.abs : :no)
  p :not_a_number unless s.respond_to?(:abs)
end
ask_local(-2)
ask_local(nil)

class Holder
  def initialize(v) = @v = v
  def ask = (@v.respond_to?(:abs) ? @v.abs : :no)
end
p Holder.new(-3).ask, Holder.new(nil).ask

$seen = 4
def seen = ($seen.respond_to?(:abs) ? $seen.abs : :no)
p seen
$seen = nil
p seen

def pick(n) = n > 0 ? 2.5 : nil
[1, 0].each do |n|
  x = pick(n)
  if x.respond_to?(:floor) then p x.floor else p :no end
end
