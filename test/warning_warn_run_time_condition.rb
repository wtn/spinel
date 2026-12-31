$stderr = $stdout
if ARGV.size > 3
  module Warning
    def self.warn(m, category: nil)
      puts("own #{m.inspect}")
    end
  end
end
warn "x"
