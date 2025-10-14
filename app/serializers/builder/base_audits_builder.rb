# frozen_string_literal: true

module Builder
  class BaseAuditsBuilder
    def initialize(payload:)
      @payload = payload
    end

    def serialize
      base_attributes.merge(optional_attributes)
    end

    private

    def base_attributes
      {
        event_id: @payload['event_id'] || SecureRandom.uuid,
        description: @payload['description'] || default_description,
        status: @payload['status'] || 'success',
        payload: @payload,
        received_at: Time.current
      }
    end

    def optional_attributes
      {}
    end

    def default_description
      raise NotImplementedError, "#{self.class} must implement #default_description"
    end
  end
end
