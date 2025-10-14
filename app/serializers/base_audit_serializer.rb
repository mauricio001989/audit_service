# frozen_string_literal: true

class BaseAuditSerializer < ActiveModel::Serializer
  attribute :id
  attribute :event_id
  attribute :service_name
  attribute :event_type
  attribute :description,
  attribute :status
  attribute :error_message
  attribute :created_at
  attribute :payload
end
