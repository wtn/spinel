class Conv
  def norm(params)
    case params
    when Hash
      Hash[params.map { |k, v| [k.to_s.tr("-", "_"), norm(v)] } ]
    else
      Table.public_send(params, :regular_update)
    end
  end
end

class Table < Hash
  alias_method :regular_update, :update unless method_defined?(:regular_update)

  def update(*others)
    others.each { |other| regular_update(other) }
    self
  end
end

p Table.new.update({ a: 1 }, { b: 2 })
