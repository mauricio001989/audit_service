# frozen_string_literal: true

module Api
  module V1
    class AuditsController < ApplicationController
      has_scope :by_invoice_id
      has_scope :by_customer_id

      def index
        @audits = apply_scopes(Audit).order(created_at: :desc)
        render json: @audits, each_serializer: dynamic_serializer
      end

      private

      def dynamic_serializer
        service_name = @audits.first&.service_name&.classify || 'Base'
        "#{service_name}AuditSerializer".constantize
      end
    end
  end
end
