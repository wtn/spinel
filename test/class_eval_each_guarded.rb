# A class_eval of known text per element of a constant, under a guard decided per element
class Buf < String
  METHODS = %w(capitalize swapcase unicode_normalize no_such_method).freeze

  METHODS.each do |m|
    if m.respond_to?(m)
      class_eval <<~RUBY, __FILE__, __LINE__ + 1
        def #{m}(...)
          "<" + to_str.#{m}(...) + ">"
        end
      RUBY
    end
  end

  %i[upcase].each do |m|
    if m.respond_to?(:to_proc)
      class_eval "def sym_#{m} = to_str.#{m}"
    end
  end

  %w(downcase).each do |m|
    if false
      class_eval "def #{m} = :never"
    end
  end
end

b = Buf.new("hEllo")
p b.capitalize, b.swapcase, b.sym_upcase, b.downcase, Buf.new("e\u0301").unicode_normalize
p Buf.method_defined?(:no_such_method), Buf.instance_method(:capitalize).owner
