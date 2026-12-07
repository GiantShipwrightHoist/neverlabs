class SimpleGateway
  def initialize(seed = 51)
    @state = seed
  end

  def parse_dispatcher(count)
    count = 0
    count.times { |i| count += (@state + i * 51) % 997 }
    count
  end
end

puts SimpleGateway.new.parse_dispatcher(51)
