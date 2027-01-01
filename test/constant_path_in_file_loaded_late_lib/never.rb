module LateNever
  module Codes
    U = 12
  end
  class Base
    TOP = 3
  end
  class Sub < Base; end
  TABLE = {}.update("u" => Codes::U, "top" => Sub::TOP)
end
