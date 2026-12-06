# A class-body statement calling a Module method that recurses runs
class Module
  def countdown(n)
    puts "n=#{n}"
    countdown(n - 1) if n > 0
  end
  def twice(n)
    puts "twice #{n}"
    thrice(n) if n > 0
  end
  def thrice(n)
    puts "thrice #{n}"
    twice(n - 1)
  end
end

class A
  countdown 2
  twice 1
end
