# frozen_string_literal: true

class Audit
  include Mongoid::Timestamps

  # Identifiers
  field :event_id, type: String
  field :service_name, type: String

  # Event information
  field :resource_type, type: String # 'Invoice', 'Customer'
  field :action, type: String        # 'invoice.created', 'customer.consulted'
  field :description, type: String
  field :status, type: String, default: "success" # 'success', 'error'

  # Entity references
  field :invoice_id, type: String
  field :customer_id, type: String

  # Error information
  field :error_message, type: String

  # Context data
  field :ip_address, type: String
  field :user_agent, type: String
  field :request_id, type: String

  # Business data
  field :amount, type: Float
  field :currency, type: String
  field :customer_name, type: String
  field :email, type: String

  # Raw payload
  field :payload, type: Hash, default: {}
  field :received_at, type: Time

  # Indexes
  index({ invoice_id: 1, created_at: -1 })
  index({ customer_id: 1, created_at: -1 })
  index({ created_at: -1 })

  # Validations
  validates :status, inclusion: { in: %w[success error] }

  # Filters
  scope :by_invoice_id, ->(id) { where(invoice_id: id) }
  scope :by_customer_id, ->(id) { where(customer_id: id) }
end
