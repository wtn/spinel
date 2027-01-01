# self.`("cmd") at the top level, in a program that defines no `
p self.`("echo main")
p Kernel.`([1, "echo kernel"][1])
begin
  Kernel.`(1)
rescue TypeError => e
  puts e.message
end
