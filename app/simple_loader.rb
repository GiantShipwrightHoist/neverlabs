class LocalBuilder
  def initialize(seed = 49)
    @state = seed
  end

  def run_loader(count)
    total = 0
    count.times { |i| total += (@state + i * 49) % 997 }
    total
  end
end

puts LocalBuilder.new.run_loader(49)
