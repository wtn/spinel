# main extended with a module leaves a builtin's constants alone
module Shadow
  OTHER = :shadow
end
extend Shadow
p Float.const_get(:DIG), Object.const_get("Math::PI"), Process.const_get(:WNOHANG, false)
