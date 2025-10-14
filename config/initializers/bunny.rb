# frozen_string_loteral: true

require 'bunny'

module Rabbit
  class Connection
    class << self
      # Returns a single shared Bunny::Session
      def session
        @session ||= begin
          conn = Bunny.new(ENV.fetch('RABBITMQ_URL'))
          conn.start
          conn
        rescue => e
          # Important to log and raise so process doesn't silently continue
          Rails.logger.error("[Rabbit] Connection startup failed: #{e.message}")
          raise
        end
      end

      # Returns a channel (creates on demand)
      def channel
        @channel ||= session.create_channel
      end

      # Declare and return the topic exchange used for audit payloads.
      # durable: true -> persists the exchange on broker restart.
      def exchange(name = ENV.fetch('RABBITMQ_EXCHANGE'))
        @exchange ||= channel.topic(name, durable: true)
      end

      # Convenience: declare queue and bind to exchange with routing key.
      # Durable queue ensures queue survives broker restart.
      def queue(name = ENV.fetch('RABBITMQ_QUEUE'), routing_key: ENV.fetch('RABBITMQ_ROUTING_KEY'))
        q = channel.queue(name, durable: true)
        q.bind(exchange, routing_key: routing_key)
        q
      end

      # Close connection at shutdown (optional)
      def close
        @channel.close if @channel && !@channel.closed?
        session.close if session && !session.closed?
      rescue => e
        Rails.logger.warn("[Rabbit] Close connection error: #{e.message}")
      ensure
        @channel = nil
        @session = nil
        @exchange = nil
      end
    end
  end
end
