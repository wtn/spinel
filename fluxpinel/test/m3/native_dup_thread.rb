# A dup or clone of a native instance stays alive while its initialize_dup
# allocates and a second thread allocates.
require "strscan"

class CopyScanner < StringScanner
  attr_reader :notes

  def initialize_dup(orig)
    super
    take_notes(orig)
  end

  def initialize_clone(orig, freeze: nil)
    super
    take_notes(orig)
  end

  private def take_notes(orig)
    @notes = Array.new(20) { |i| "note #{i} of #{orig.rest}" }
  end
end

src = CopyScanner.new("alpha beta")
src.scan(/alpha /)
# ivars and a singleton method: copying them allocates before the hook runs
8.times { |i| src.instance_variable_set(:"@v#{i}", "value #{i}") }
def src.kind = :source

done = false
started = Queue.new
churn = Thread.new do
  rounds = 0
  until done
    Array.new(20) { |i| "churn #{i}" }
    rounds += 1
    started << true if rounds == 1
    Thread.pass
  end
  rounds > 1
end
started.pop

bad = 0
50.times do
  [src.dup, src.clone].each do |c|
    Thread.pass
    bad += 1 unless c.rest == "beta" && c.instance_variable_get(:@v7) == "value 7" &&
                    c.notes.size == 20 && c.notes.last == "note 19 of beta"
  end
end
done = true
p bad, churn.value
