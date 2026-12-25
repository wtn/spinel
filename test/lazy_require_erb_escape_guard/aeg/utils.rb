# rack/utils.rb's shape
require "erb"

module Aeg
  module Utils
    module_function

    def escape(s) = s.to_s

    if defined?(ERB::Escape) && ERB::Escape.instance_method(:html_escape)
      define_method(:escape_html, ERB::Escape.instance_method(:html_escape))
    else
      def escape_html(string)
        string.to_s.gsub("&", "&amp;").gsub("<", "&lt;")
      end
    end
  end
end
