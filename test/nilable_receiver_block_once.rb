# a receiver which may be nil and needs statements of its own runs them once
$log = []
def int(f) = f ? nil : 1
def flt(f) = f ? nil : 1.5
def arg(v)
  $log << :arg
  v
end
def done(v)
  p v, $log
  $log.clear
end

done((begin; $log << :a; int(false); end).floor(arg(0)))
done((begin; $log << :a; int(false); end).divmod(arg(2)))
done((begin; $log << :a; int(false); end).abs)
done((if $log.empty? then $log << :if; int(false) end).pow(2))
r = (begin; $log << :a; int(false); end).floor(1)
done(r)
done((begin; $log << :a; flt(false); end).floor(1))
done((begin; $log << :a; flt(false); end).abs)
done((begin; $log << :a; flt(false); end).divmod(2))
done((begin; $log << :a; flt(false); end).coerce(2))
done((begin; $log << :a; flt(false); end).to_i)

# and a nil one still raises after its statements
begin
  (begin; $log << :a; int(true); end).floor(arg(0))
rescue NoMethodError => e
  done(e.message)
end
begin
  (begin; $log << :a; flt(true); end).abs
rescue NoMethodError => e
  done(e.message)
end
begin
  int(true).divmod(arg(2))
rescue NoMethodError => e
  done(e.message)
end
begin
  flt(true).floor(arg(0))
rescue NoMethodError => e
  done(e.message)
end
