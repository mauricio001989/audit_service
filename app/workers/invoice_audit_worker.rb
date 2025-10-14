# frozen_string_literal: true

class InvoiceAuditWorker < BaseWorker
  QUEUE_NAME = 'invoice-service.invoice.created'

  def work(payload)
    enriched_payload = payload.merge('event_type' => 'invoice')
    service = Audits::CreateService.new(params: enriched_payload)
    service.execute!

    ack!
  end
end
