def t(label)
  p [label, yield]
rescue => e
  p [label, e.class, e.message]
end

big = 2**70
t(:to_int) { Complex(big, 0).to_int }
t(:to_i) { Complex(big, 0).to_i }
t(:to_i_negative) { Complex(-big, 0).to_i }
t(:to_i_word_edge) { Complex(2**63, 0).to_i }
t(:to_i_below_edge) { Complex(2**62, 0).to_i }
t(:to_r) { Complex(big, 0).to_r }
t(:to_r_negative) { Complex(-big, 0).to_r }
t(:rationalize) { Complex(big, 0).rationalize }
t(:rationalize_eps) { Complex(big, 0).rationalize(Rational(1, 100)) }
t(:float_part_to_i) { Complex(1e20, 0).to_i }
t(:float_part_to_r) { Complex(1e20, 0).to_r }
t(:float_part_rationalize) { Complex(1e20, 0).rationalize }
t(:imaginary_integer) { Complex(big, 1).to_i }
t(:imaginary_float_zero) { Complex(big, 0.0).to_i }
t(:imaginary_to_r) { Complex(big, 2).to_r }
t(:infinity) { Complex(Float::INFINITY, 0).to_i }
t(:nan) { Complex(Float::NAN, 0).to_i }
t(:to_f) { Complex(big, 0).to_f }
t(:to_c) { Complex(big, 0).to_c }
t(:kernel_integer) { Integer(Complex(big, 0)) }
t(:kernel_integer_float_part) { Integer(Complex(1e20, 0)) }
t(:kernel_integer_imaginary) { Integer(Complex(big, 1)) }
t(:send_to_i) { Complex(big, 0).send(:to_i) }
t(:map_to_i) { [Complex(big, 0)].map(&:to_i) }
