# A Symbol read out of an options Hash held in an instance variable, an
# attr_reader or a dup'd Hash converts through to_proc, as the validators of
# Active Model's allow_nil and allow_blank options do.
class Record
  def nil_ok? = true
  def blank_ok? = false
end

class Validator
  attr_reader :options

  def initialize(options = {})
    @options = options.dup.freeze
  end

  def allow_nil?(record)
    if options[:allow_nil].respond_to?(:to_proc)
      options[:allow_nil].to_proc.call(record)
    else
      options[:allow_nil]
    end
  end

  def allow_blank?(record)
    opt = @options[:allow_blank]
    opt.respond_to?(:to_proc) ? opt.to_proc.call(record) : opt
  end
end

r = Record.new
p Validator.new(attributes: [:title], allow_nil: :nil_ok?).allow_nil?(r)
p Validator.new(attributes: [:title], allow_nil: :blank_ok?).allow_nil?(r)
p Validator.new(attributes: [:title], allow_nil: true).allow_nil?(r)
p Validator.new(attributes: [:title], allow_nil: proc { |x| x.nil_ok? }).allow_nil?(r)
p Validator.new(attributes: [:title], allow_blank: :blank_ok?).allow_blank?(r)
p Validator.new(attributes: [:title], allow_blank: false).allow_blank?(r)
p Validator.new({ attributes: [:title], allow_blank: :nil_ok? }).allow_blank?(r)

# The Symbol's proc takes its receiver as the callers pass it, objects of
# several classes here, beside a proc called with Integers and a hash that
# holds Arrays, Symbols, true, a proc and nil.
class Topic
  def initialize(**) = nil
  def condition_is_true = true
  def condition_is_false = false
end

class PerEach
  attr_reader :options

  def initialize(options = {})
    @options = options.except(:class).freeze
  end

  def allow_nil?(record)
    if options[:allow_nil].respond_to?(:to_proc)
      options[:allow_nil].to_proc.call(record)
    else
      options[:allow_nil]
    end
  end
end

twice = proc { |n| n * 2 }
p twice.call(4)
p PerEach.new(attributes: [:title, :content], allow_nil: :condition_is_true).allow_nil?(Topic.new)
p PerEach.new(attributes: [:title], allow_nil: :condition_is_false).allow_nil?(Topic.new(content: nil))
p PerEach.new(attributes: [:title], allow_nil: true).allow_nil?(Topic.new)
p PerEach.new(attributes: [:title], allow_nil: nil).allow_nil?(Topic.new)
p PerEach.new(attributes: [:title], allow_nil: ->(t) { t.condition_is_true }).allow_nil?(Topic.new)
p PerEach.new(attributes: [:title], allow_nil: [1, 2]).allow_nil?(Topic.new) rescue p $!.class

# A local filled from a reader's element converts the same way, with or
# without `self.`.
class ByReader
  attr_reader :options

  def initialize(options = {}) = @options = options
  def call_it(record) = (opt = options[:check]; opt.to_proc.call(record))
  def call_self(record) = (opt = self.options[:check]; opt.to_proc.call(record))
end

p ByReader.new(check: :nil_ok?).call_it(r)
p ByReader.new(check: :blank_ok?).call_self(r)
