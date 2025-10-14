# frozen_string_literal: true

class CustomerAuditWorker < BaseWorker
  QUEUE_NAME = 'customer-service.customer.show'

  def work(payload)
    enriched_payload = payload.merge('queue_name' => 'customer')
    service = Audits::CreateService.new(params: enriched_payload)
    service.execute!

    ack!
  end
end
