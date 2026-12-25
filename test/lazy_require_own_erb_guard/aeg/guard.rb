require_relative "../own_erb"

module Aeg
  module Guard
    if defined?(ERB::Escape)
      def self.has = true
    else
      def self.has = false
    end
  end
end
