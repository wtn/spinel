# A value an iteration over a boxed receiver yields is positional to a proc
# with keyword parameters, a Hash too; a Hash passed as keywords stays one.
pr = proc { |*a, **kw| [a, kw] }
show = proc { |*a, **kw| p [a, kw]; false }
def box(x) = [x, 1, "s"][0]
list = box([{a: 1}, {b: 2}])
pairs = box({x: {c: 3}})
p list.map(&pr)
p list.collect(&pr)
p list.flat_map(&pr)
p list.filter_map(&pr)
list.each(&show)
list.each_entry(&show)
list.reverse_each(&show)
p list.select(&show), list.filter(&show), list.reject(&show)
p list.partition(&show)
p list.find(&show), list.find_index(&show), list.index(&show), list.rindex(&show)
p list.any?(&show), list.all?(&show), list.none?(&show), list.one?(&show)
p list.count(&show)
p list.take_while(&show), list.drop_while(&show)
p list.group_by(&pr)
p list.sort_by { |x| x.size }.map(&pr)
p list.sum([], &pr)
p list.uniq(&pr)
p list.min_by(&show) rescue p $!.class
p list.chunk_while { true }.to_a
p list.each_with_index.map(&pr)
list.each_with_index(&show)
list.each_with_object(0, &show)
list.each_slice(1, &show)
list.each_cons(1, &show)
list.cycle(1, &show)
p list.inject { |x, y| x }
p list.map.with_index(&pr)
p list.zip([{z: 1}, 2]).map(&pr)
p pairs.map(&pr)
pairs.each(&show)
pairs.each_value(&show)
pairs.each_pair(&show)
p pairs.select(&show), pairs.filter_map(&pr), pairs.flat_map(&pr)
p pairs.transform_values(&pr)
p pairs.count(&show)
list.delete_if(&show)
p list.map!(&pr)
p box([{a: 1}]).find_all(&show)
p box([{a: 1}]).each_entry.map(&pr)
p box([{a: 1}]).sum([], &pr)
p box([{a: 1}]).min_by(&show)
p box([{a: 1}]).sort_by(&pr).size
p box([{a: 1}]).uniq(&pr)
p box([{a: 1}]).to_h { |h| [h, 1] }
def y1 = yield({k: 1})
p y1(&pr)
def y2 = yield(k: 2)
p y2(&pr)
def y3(o) = yield(**o)
p y3({k: 3}, &pr)
p box(pr).call(k: 4)
p box(pr).call({k: 5})
p box(pr).yield(k: 6)
def y4(&b) = b.call(k: 7)
p y4(&pr)
zero = proc { |*a, **kw| p [a, kw]; 0 }
h = box({x: {c: 3}})
p h.merge({x: {d: 4}}, &zero)
h.update({x: {e: 5}}, &zero) rescue p $!.class
p h.merge!({x: {f: 6}}, &zero)
l = box([{a: 1}, {b: 2}])
p l.bsearch(&zero)
p l.bsearch_index(&zero) rescue p $!.class
p l.sort(&zero).size
p l.each_entry.with_index.map(&zero)
p l.to_enum.map(&zero)
p box([{a: 1}]).reduce(0, &zero)
p box({x: 1}).to_a.map(&zero)
p box([[{a: 1}, {b: 2}]]).to_h(&proc { |*a, **kw| p [a, kw]; [1, 2] })
e = Enumerator.new { |y| y << {z: 1}; y.yield({w: 2}) }
p box(e).map(&zero)
e.each(&zero)
p box(e).select(&zero)
p l.delete({q: 1}, &zero)
p box({k: {v: 1}}).fetch(:zz, {}, &zero) rescue p $!.class
p box({k: {v: 1}}).each_with_object(1, &zero)
p l.fill(&zero) rescue p $!.class
p l.index_by(&zero) rescue p $!.class
