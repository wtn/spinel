def sa(*a, &b) = [1, 2, 3, 4].slice_after(*a, &b)
def sr(*a, &b) = (1..4).slice_after(*a, &b)

p sa { |x| x.even? }.to_a
p sa(2).to_a
p sr { |x| x.even? }.to_a
p sr(3).to_a

[[:sa, [1, 2]], [:sa, []], [:sr, [1, 2]], [:sr, []]].each do |m, args|
  begin
    send(m, *args)
  rescue ArgumentError => e
    puts "#{m}: #{e.message}"
  end
end
