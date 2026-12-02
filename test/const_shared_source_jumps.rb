# A constant or a global assigned from a call shares the Array with the
# source the call returned, as in CRuby: through a `break` inside another
# `break`'s value, a method that calls itself with its parameters in
# another order, and a method with a bare `return`.
def relay
  yield
end
$a = ["a"]
$b = ["b"]
B1 = relay { break(begin; break $b if ARGV.length < 5; $a; end) }
B1[0] = :x
p B1, $a, $b
B2 = relay { break(begin; break $b if ARGV.length > 5; $a; end) }
B2 << 1
p B2, $a, $b
$c = ["c"]
B3 = relay { break(begin; 1; $c; end) }
B3[0] = :y
p B3, $c

$d = ["d"]
$e = ["e"]
$f = ["f"]
def turn(x, y, z, n)
  return x if n == 0
  turn(y, z, x, n - 1)
end
T1 = turn($d, $e, $f, 2)
T1[0] = :t
p T1, $d, $e, $f
T2 = turn($d, $e, $f, 1)
T2 << 2
p T2, $d, $e, $f
$g = ["g"]
$h = ["h"]
def ping(x, y, n) = n > 0 ? pong(y, x, n - 1) : x
def pong(x, y, n) = n > 0 ? ping(x, y, n - 1) : y
P1 = ping($g, $h, 3)
P1 << :p
p P1, $g, $h

$src = ["s"]
def after
  yield
  return if ARGV.length > 5
  $src
end
$out = after { break 1 if ARGV.length > 5 }
$out[0] = :z
p $out, $src
$i = ["i"]
def pair
  return if ARGV.length > 5
  [$i, 0]
end
$j, other = pair
$j = 1 if ARGV.length > 5
$j << 3
p $j, $i, other
