# Object#to_json after require "json": a value or an object of the program
# without a to_json of its own is written by the generator

require "json"

p 1.to_json, "a".to_json, [1, "b", nil].to_json, nil.to_json, true.to_json, { a: 1 }.to_json
p :s.to_json, 1.5.to_json, "é\n".to_json, [].to_json, {}.to_json

class Foo
  def to_s = "foo"
end
p Foo.new.to_json, [Foo.new].to_json, { a: Foo.new }.to_json, JSON.generate([Foo.new])
p Foo.new.to_json(indent: "  "), [1, [2]].to_json(JSON::State.new(indent: "  ", array_nl: "\n"))

class Bar
  def to_json(*) = "BAR"
end
p Bar.new.to_json, [Bar.new].to_json, { k: Bar.new }.to_json

class Plain; end
p Plain.new.to_json =~ /\A"#<Plain:0x\h+>"\z/

S = Struct.new(:a, :b)
p S.new(1, 2).to_json
p Time.at(0).utc.to_json
p (1..3).to_json

# the generator calls the to_json of a program object, with or without options
class Baz
  def to_json(state = nil, *) = %("baz#{state.nil? ? "-" : "+"}")
end
st = JSON::State.new
p JSON.generate(Bar.new), JSON.generate([Bar.new]), JSON.generate({ a: Bar.new }), JSON.generate(Baz.new)
p JSON.dump(Bar.new), JSON.dump([Bar.new, Baz.new]), JSON.dump(Foo.new), JSON.dump(nil), JSON.dump({ a: 1 })
p Bar.new.to_json(st), Baz.new.to_json(st), Foo.new.to_json(st), [1, Foo.new].to_json(st), { a: 1 }.to_json(st)
p JSON.generate(Bar.new, indent: "  "), JSON.pretty_generate(Baz.new)
class Bad
  def to_json(*) = 1
end
begin
  JSON.generate(Bad.new)
rescue TypeError => e
  p e.class
end
