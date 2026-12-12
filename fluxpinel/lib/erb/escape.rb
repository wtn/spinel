# erb/escape.rb -- ERB::Escape.html_escape in Ruby. CRuby's is a C
# extension (erb/escape.so); the table is that of CGI.escapeHTML.

class ERB
  module Escape
    HTML_ESCAPE = { "&" => "&amp;", "<" => "&lt;", ">" => "&gt;", "\"" => "&quot;", "'" => "&#39;" }.freeze

    def html_escape(s)
      s = s.to_s
      s.match?(/[&<>"']/) ? s.gsub(/[&<>"']/, HTML_ESCAPE) : s
    end
    module_function :html_escape
  end
end
