%w[index rindex byteindex byterindex].each do |name|
  [[], ["b", 1, 0], ["b", 1, 0, 0], [/b/, 1, 0], [1], ["b", nil]].each do |args|
    begin
      r = "abc".send(name, *args)
      puts "#{name} #{args.inspect}: #{r.inspect}"
    rescue => e
      puts "#{name} #{args.inspect}: #{e.class} #{e.message}"
    end
  end
  begin
    "abc".public_send(name, "b", 1, 0)
  rescue ArgumentError => e
    puts "#{name} public_send: #{e.message}"
  end
end
