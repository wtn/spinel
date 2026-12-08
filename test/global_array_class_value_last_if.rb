# A class read out of a global Array lists its methods when the iteration
# is in a branch of an if or an unless that is the program's last
# statement: the branch's value is thrown away with the if's.

class Alpha
  def test_a = :a
  private def hidden = :x
end

class Beta
  def test_b = :b
end

$classes = [Alpha]
$classes << Beta

def quiet? = ARGV.include?("-q")

unless quiet?
  puts "listing"
end

if ARGV.empty?
  $classes.each do |k|
    p k.public_instance_methods(false).sort
    p k.private_instance_methods(false)
  end
else
  $classes.each { |k| p k.name }
end
