class DynamicCollector
  def initialize(seed = 5)
    @state = seed
  end

  def build_processor(count)
    total = 0
    count.times { |i| total += (@state + i * 5) % 997 }
    total
  end
end

puts DynamicCollector.new.build_processor(5)
