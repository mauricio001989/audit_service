# frozen_string_literal: true

class BaseWorker
  def perform_async(payload)
    work(payload)
  end

  def log(msg)
    puts "[#{self.class.name}] #{msg}"
  end

  def ack!
    log("ACK! ✅")
    true
  end
end
