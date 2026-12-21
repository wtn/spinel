ENV["SP_MASGN_A"] = "one"
old = {}
key = "SP_MASGN_A"
old[key], ENV[key] = ENV[key], "two"
p old, ENV[key]

def with_env(kv)
  saved = {}
  kv.each { |k, v| saved[k], ENV[k] = ENV[k], v }
  yield
ensure
  saved.each { |k, v| ENV[k] = v }
end

with_env("SP_MASGN_A" => "inner", "SP_MASGN_B" => "b") do
  p [ENV["SP_MASGN_A"], ENV["SP_MASGN_B"]]
end
p [ENV["SP_MASGN_A"], ENV["SP_MASGN_B"]]

def name(trace, n)
  trace << "key #{n}"
  "SP_MASGN_#{n}"
end

trace = []
n, ENV[name(trace, "C")] = (trace << "rhs"; 3), "cee"
p n, ENV["SP_MASGN_C"], trace

ENV["SP_MASGN_D"], z = nil, 1
p ENV["SP_MASGN_D"], z

begin
  ENV["SP_MASGN_E"], z = 5, 1
rescue TypeError => e
  puts e.message
end
