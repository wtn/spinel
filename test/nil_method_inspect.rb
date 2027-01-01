# inspect and to_s of a nil where the compiler expects a Method
class Named
  def greet(*args) = "named #{args.size}"
end

def captured(value) = value&.method(:greet)

list = [Named.new, 3]
missing = list[9]&.method(:greet)
p missing.inspect, missing.to_s, "#{missing}", missing.nil?
p missing
p list[9]&.method(:greet).inspect, list[9]&.method(:greet).to_s
p captured(nil).inspect, captured(nil).to_s
p missing&.inspect

present = list[0]&.method(:greet)
p present.inspect == present.to_s, present.inspect.start_with?("#<Method: Named#greet(*args)")
p present.call(1)
p captured(list[0]).inspect == present.inspect
calls = 0
p (calls += 1; list[9])&.method(:greet).inspect, calls
