# select!, reject! and their kind change the Array as they go: a raise, a
# break, a throw or a return of the block leaves what it refused out.
%i[delete_if reject! select! keep_if filter!].each do |m|
  a = [1, 2, 3, 4, 5]
  begin
    a.send(m) { |x| raise "q" if x == 4; x.odd? }
  rescue => e
    p [m, e.message, a]
  end
  a = [1, 2, 3, 4, 5]
  p [m, a.send(m) { |x| break :b if x == 4; x.odd? }, a]
  a = [1, 2, 3, 4, 5]
  catch(:z) { a.send(m) { |x| throw :z if x == 4; x.odd? } }
  p [m, a]
  a = [1, 2, 3, 4, 5]
  seen = []
  a.send(m) { |x| seen << a.dup; x.odd? }
  p [m, seen, a]
  a = [1, 2, 3, 4, 5]
  a.send(m) { |x| a << 9 if x == 1 && a.size < 7; x.odd? }
  p [m, a]
  a = [1, 2, 3, 4, 5]
  a.send(m) { |x| a.clear if x == 3; x.odd? }
  p [m, a]
  a = [1, 2, 3, 4, 5]
  begin
    a.send(m) { |x| a.freeze if x == 3; x.odd? }
  rescue => e
    p [m, e.class, a]
  end
  begin
    a = [1, 2, 3, 4, 5]
    p a.send(m) { |x| (a.freeze; break) if x == 4; x.odd? }
  rescue => e
    p [m, e.class, a]
  end
end

def leave(a) = a.reject! { |x| return :r if x == 3; true }
a = [1, 2, 3]
p leave(a), a

# a typed Array, an enumerator, one filter in another, a Fiber and a retry
s = "abcd".chars
begin
  s.reject! { |c| raise "x" if c == "c"; c == "a" }
rescue => e
  p s
end
a = %w[a b c d]
p a.select!.with_index { |_, i| break i if i == 2; i == 1 }, a
a = [[1, 2, 3], [4, 5, 6]]
p a.reject! { |b| b.select! { |x| break if x == 3; x == 2 }; b.size == 2 }, a
a = [1, 2, 3, 4]
f = Fiber.new { a.delete_if { |x| Fiber.yield a.dup if x > 2; x.odd? } }
p f.resume, f.resume, f.resume, a
a = [1, 2, 3, 4]
tries = 0
begin
  a.delete_if { |x| (tries += 1) == 2 ? raise("again") : x == 1 }
rescue
  retry
end
p a, tries
b = %w[x y z]
c = b.dup
b.keep_if { |x| x != "x" }
p b.map { |x| c.any? { |y| y.equal?(x) } }
p [1, 2].select! { true }, [1, 2].keep_if { true }, [].reject! { true }, [nil, false].delete_if(&:nil?)
