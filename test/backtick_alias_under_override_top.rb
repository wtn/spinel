# an alias of Kernel's ` at the top level, beside a def of `
alias old_tick `
def `(s) = "top:" + old_tick(s)
class X
  def run = `echo b`
end
p `echo a`, X.new.run
