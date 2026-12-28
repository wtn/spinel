$log = []
def bump(tag)
  $log << tag
  $log.length
end

class Base
  def chase_chain(o)
    o.kid.kid.kid.kid.kid.kid.kid.kid.tag
  end

  def chase_args(o)
    o.mix(o.mix(o.mix(o.mix(1))))
  end

  def pick_and_call(o)
    pick(o).secret
  end

  def safe_chain(o)
    pick(o)&.kid&.kid&.tag
  end

  def mutate_recv_in_arg(o, other)
    o.take(o = other)
  end

  def run_stmt_kw(o)
    pick(o).items(bump(:p), x: bump(:x), y: bump(:y)) { |v| $log << [:yielded, v] }
    :done
  end

  def run_expr_kw(o)
    pick(o).items(bump(:ep), x: bump(:ex), y: bump(:ey)) { |v| v * 10 }
  end

  def run_writer(o)
    pick(o).slot = bump(:w)
    :wrote
  end

  def run_kwsplat(o)
    pick(o).kw_take(b: bump(:kwb), **make_hash)
  end

  def make_hash
    $log << :mkh
    { a: 1 }
  end

  def run_str_mut(o, s)
    o.append_bang(s)
  end

  def pick(o)
    $log << :pick
    o
  end
end

class Sub < Base
  attr_reader :tag, :slot

  def initialize(tag)
    @tag = tag
    @slot = 0
  end

  protected

  attr_writer :slot

  def kid
    self
  end

  def mix(n)
    n + 1
  end

  def secret
    @tag
  end

  def take(v)
    [@tag, v.tag]
  end

  def items(p, x:, y:)
    yield(p + x + y)
  end

  def kw_take(a:, b:)
    [a, b]
  end

  def append_bang(s)
    s << "!"
  end
end

s1 = Sub.new(:s1)
s2 = Sub.new(:s2)
b = Base.new

p s1.chase_chain(s1)
p s1.chase_args(s1)

$log.clear
p [:sub_pick, s1.pick_and_call(s1), $log.dup]
$log.clear
begin
  b.pick_and_call(s1)
rescue NoMethodError => e
  p [:base_pick, e.name, e.receiver == s1, $log.dup]
end

$log.clear
p [:sub_safe_nil, s1.safe_chain(nil), $log.dup]
$log.clear
p [:base_safe_nil, b.safe_chain(nil), $log.dup]
$log.clear
p [:sub_safe_obj, s1.safe_chain(s1), $log.dup]
$log.clear
begin
  b.safe_chain(s1)
rescue NoMethodError => e
  p [:base_safe_obj, e.name, $log.dup]
end

p [:sub_mut_recv, s1.mutate_recv_in_arg(s1, s2)]
begin
  b.mutate_recv_in_arg(s1, s2)
rescue NoMethodError => e
  p [:base_mut_recv, e.receiver == s1, e.args.length]
end

$log.clear
p [:sub_stmt_kw, s1.run_stmt_kw(s1), $log.dup]
$log.clear
begin
  b.run_stmt_kw(s1)
rescue NoMethodError => e
  p [:base_stmt_kw, e.name, e.receiver == s1, $log.dup]
end

$log.clear
p [:sub_expr_kw, s1.run_expr_kw(s1), $log.dup]
$log.clear
begin
  b.run_expr_kw(s1)
rescue NoMethodError => e
  p [:base_expr_kw, e.name, e.receiver == s1, $log.dup]
end

$log.clear
p [:sub_writer, s1.run_writer(s1), s1.slot, $log.dup]
$log.clear
begin
  b.run_writer(s1)
rescue NoMethodError => e
  p [:base_writer, e.name, s1.slot, $log.dup]
end

$log.clear
p [:sub_kwsplat, s1.run_kwsplat(s1), $log.dup]
$log.clear
begin
  b.run_kwsplat(s1)
rescue NoMethodError => e
  p [:base_kwsplat, e.name, $log.dup]
end

buf = +"hi"
s1.run_str_mut(s1, buf)
p [:sub_str_mut, buf]
begin
  b.run_str_mut(s1, buf)
rescue NoMethodError => e
  p [:base_str_mut, e.name, buf]
end

pr = proc { pick(s1).kid.kid.tag }
$log.clear
p [:rself_sub, s1.instance_exec(&pr), $log.dup]
$log.clear
begin
  b.instance_exec(&pr)
rescue NoMethodError => e
  p [:rself_base, e.name, $log.dup]
end
