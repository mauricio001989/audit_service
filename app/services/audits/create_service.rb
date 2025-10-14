# frozen_string_literal: true

module Audits
  class CreateService
    def initialize(params:)
      @params = params
    end

    def execute!
      serialized_data = builder_class.new(payload: @params).serialize

      Audit.create!(JSON.parse(serialized_data.to_json))
    rescue => e
      Rails.logger.error e.message
      raise e
    end

    private

    def builder_class
      service_name = @params['event_type'].classify

      "Builder::#{service_name}AuditsBuilder".constantize
    end
  end
end
