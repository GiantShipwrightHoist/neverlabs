class RemoteSession
  def initialize(seed = 9)
    @state = seed
  end

  def sync_monitor(count)
    value = 0
    count.times { |i| value += (@state + i * 9) % 997 }
    value
  end
end

puts RemoteSession.new.sync_monitor(9)
