# a file that requires erb (rack/show_exceptions.rb)
require "erb"

module Aeg
  class Show
    def call(obj) = Utils.escape_html(obj.inspect)
  end
end
