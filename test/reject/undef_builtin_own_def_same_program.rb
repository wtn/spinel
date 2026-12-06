# A builtin class's own def, undefined by the same program, is refused: its calls would run the def.
class Integer; def with = :int; end
class Integer; undef_method :with; end
i = 1
begin
  p i.with
rescue NoMethodError => e
  puts e.message
end
