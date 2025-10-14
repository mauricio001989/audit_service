# frozen_string_literal:true

module Builder
  class InvoiceAuditsBuilder < BaseAuditsBuilder
    private

    def optional_attributes
      {
        invoice_id: @payload['invoice_id'],
        amount: @payload['amount'],
        customer_id: @payload['customer_id'],
        error_message: @payload['error_message']
      }.compact
    end

  def default_description
      "Invoice event"
    end
  end
end
