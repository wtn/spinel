# Kernel#Array in a program that defines to_ary or to_a on a builtin class,
# spliced by the parser for a program that calls Array; the analysis renames
# the call (desugar_kernel_array). CRuby asks such a value to_ary, then to_a,
# private or not; a value of another class goes to the builtin.
def __sp_kernel_array(value)
  case value
  when Integer, Float, String, Symbol, NilClass, TrueClass, FalseClass, Hash
    answer = value.respond_to?(:to_ary, true) ? value.__send__(:to_ary) : nil
    converter = "to_ary"
    if nil.equal?(answer)
      answer = value.respond_to?(:to_a, true) ? value.__send__(:to_a) : nil
      converter = "to_a"
    end
    return [value] if nil.equal?(answer)
    raise TypeError, "can't convert #{value.class} to Array (#{value.class}##{converter} gives #{answer.class})" unless Array === answer
    answer
  else
    Array(value)
  end
end
