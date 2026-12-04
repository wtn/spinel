# Thread#kill of the main thread is CRuby's exit: a SystemExit raised in
# main, from itself or from another thread, that its rescue may take and
# that, uncaught, runs the ensures and the at_exit hooks and exits 0
at_exit { puts "at_exit #{$!.inspect}" }
begin
  begin
    Thread.current.kill
    puts "not reached"
  rescue SystemExit => e
    puts "rescued #{e.class} #{e.status} #{e.message}"
  end
  puts "goes on"
  Thread.new { sleep 0.05; Thread.main.kill }
  begin
    loop { sleep 0.01 }
  rescue Exception => e
    puts "rescued #{e.class} #{e.success?}"
  end
  Thread.new { sleep 0.05; Thread.main.exit }
  x = 0
  loop { x += 1 }
ensure
  puts "ensure"
end
puts "not reached either"
