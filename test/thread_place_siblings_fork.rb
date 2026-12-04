# With SPINEL_PLACE_SIBLINGS=2, a fork child starts its threads on helpers
# of its own: main's open group named a helper of the parent's, which the
# child does not have, and a thread placed there never ran.
ENV["SPINEL_PLACE_SIBLINGS"] = "2"
p Thread.new { 1 }.value
pid = fork do
  p Thread.new { 2 }.value
  p [Thread.new { 3 }, Thread.new { 4 }].map(&:value)
  exit!(0)
end
Process.wait(pid)
p $?.success?
