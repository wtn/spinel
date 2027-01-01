# a question put straight to the class, module or value that const_get gives
p Object.const_get("Process::Status").method_defined?(:to_s), Object.const_get("File::Stat").public_method_defined?(:zork)
p Object.const_get("Process::Status").respond_to?(:new), File.const_get(:Stat).method_defined?(:to_s)
p Object.const_get("Float::DIG").respond_to?(:zork), Object.const_get("Thread::Mutex").respond_to?(:new)
status = Object.const_get("Process::Status")
p status, status.respond_to?(:new), status.method_defined?(:to_s)
begin
  Process.const_get(:WNOHANG).new
rescue NoMethodError => e
  puts e.message
end
begin
  Object.const_get("File::Constants").new
rescue NoMethodError => e
  p e.class
end
p Object.const_get("Thread::Queue").new.class
