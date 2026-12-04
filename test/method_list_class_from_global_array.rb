# A class read out of a global, a class variable or a constant Array
# lists its methods, as one read out of a local Array does

class ATest
  def test_a = :a
  def helper = 1
  private :helper
end
class BTest < ATest
  def test_b = :b
end

$classes = []
$classes << ATest
$classes.push(BTest)
p $classes.first.public_instance_methods(false)
p $classes.first.instance_methods(false)
p $classes.last.public_instance_methods.include?(:test_a)
k = $classes.first
p k.public_instance_methods(false)
$classes.each { |c| p [c, c.public_instance_methods(false).sort] }
p $classes.size

# a test runner's list, filled by inherited
class Runner
  @@classes = []
  def self.inherited(k)
    super
    @@classes << k
  end
  def self.list = @@classes.map { |c| [c.name, c.public_instance_methods(false).sort] }
end
class T1 < Runner
  def test_x = 1
end
class T2 < Runner
  def test_y = 1
  def test_z = 1
end
p Runner.list

LIST = [ATest]
LIST << BTest
p LIST.map { |c| c.public_instance_methods(false) }
p LIST[1].instance_methods(false)
