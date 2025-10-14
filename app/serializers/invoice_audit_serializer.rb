# frozen_string_literal: true

class InvoiceAuditSerializer < BaseAuditSerializer
  attribute :invoice_id
  attribute :amount
  attribute :currency
  attribute :customer_id
end
