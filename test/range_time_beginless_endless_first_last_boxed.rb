class Range; def foo = 1; end
a = [(..Time.at(5)), (Time.at(1)..), (1.0..2.0)]
a.each do |r|
  begin; p r.first.class; rescue => e; p e.class; end
  begin; p r.last.class; rescue => e; p e.class; end
end
