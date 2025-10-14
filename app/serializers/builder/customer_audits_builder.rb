# frozen_string_literal:true


module Builder
  class CustomerAuditsBuilder < BaseAuditsBuilder
    private

    def optional_attributes
      {
        customer_id: @payload['customer_id'],
        customer_name: @payload['customer_name'],
        email: @payload['email'],
        error_message: @payload['error_message']
      }.compact
    end

    def default_description
      "Customer event"
    end
  end
end
