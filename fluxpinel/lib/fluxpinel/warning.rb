# warning.rb -- the module Warning: the categories of warnings and
# Warning.warn.
#
# spinel has no Warning. Fluxpinel loads this file at the first read of the
# constant (src/global.c). A program turns a category on or off
# (`Warning[:deprecated] = true`, as minitest/autorun does) and reads it.
# Fluxpinel itself writes no warning of a category, so the values change
# nothing in its own output.
module Warning
  @categories = { deprecated: false, experimental: true, performance: false, strict_unused_block: false }

  def self.categories
    @categories.keys
  end

  def self.[](category)
    raise TypeError, "wrong argument type #{category.class} (expected Symbol)" unless category.is_a?(Symbol)
    raise ArgumentError, "unknown category: #{category}" unless @categories.key?(category)
    @categories[category]
  end

  def self.[]=(category, flag)
    raise TypeError, "wrong argument type #{category.class} (expected Symbol)" unless category.is_a?(Symbol)
    raise ArgumentError, "unknown category: #{category}" unless @categories.key?(category)
    @categories[category] = flag ? true : false
    flag
  end

  # Writes the message to $stderr, unless its category is off. An instance
  # method, as in CRuby: `super` of a Warning.warn, a `def warn` in the module
  # and a module that a program mixes in find it.
  def warn(message, category: nil)
    raise TypeError, "wrong argument type #{message.class} (expected String)" unless message.is_a?(String)
    return if !category.nil? && !Warning[category]
    $stderr.write(message)
    nil
  end

  extend self
end
