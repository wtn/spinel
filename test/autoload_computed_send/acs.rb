module Acs
  autoload :Store, "acs/store"
  def self.store = Store.new.kind
end
