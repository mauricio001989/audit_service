# frozen_string_literal: true

class CustomerAuditSerializer < BaseAuditSerializer
  attribute :customer_id
  attribute :customer_name
  attribute :email
end
