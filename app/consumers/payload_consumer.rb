# frozen_string_literal: true

require 'yaml'

class PayloadConsumer
  MAX_RETRIES = 3
  SHUTDOWN_SIGNALS = [ 'INT', 'TERM' ].freeze

  class << self
    def start
      @shutdown = false
      setup_signal_handlers
      initialize_workers
      run_consumption_loop
    ensure
      graceful_shutdown
    end

    def stop
      @shutdown = true
    end

    private

    def setup_signal_handlers
      SHUTDOWN_SIGNALS.each do |signal|
        trap(signal) do
          puts "\n[Consumer] Received #{signal} signal, initiating graceful shutdown..."
          stop
        end
      end
    end

    def initialize_workers
      @channel = Rabbit::Connection.channel
      @workers = []

      config = YAML.load_file(Rails.root.join('config/snake_workers.yml'))['workers']

      config.each do |worker_name|
        worker_class = worker_name.constantize
        queue_name = worker_class::QUEUE_NAME

        queue = Rabbit::Connection.queue(queue_name, routing_key: queue_name)

        consumer = queue.subscribe(manual_ack: true, block: false) do |delivery_info, _, body|
          process_message(@channel, delivery_info, body, worker_class, queue_name)
        end

        @workers << { consumer: consumer, queue: queue_name, class: worker_name }
        puts "[Consumer] Listening on #{queue_name} for #{worker_name}"
      end

      puts "[Consumer] All workers initialized with retry logic (max: #{MAX_RETRIES})"
    end

    def run_consumption_loop
      until @shutdown
        sleep 1
      end
    end

    def graceful_shutdown
      puts "\n[Consumer] Starting graceful shutdown..."

      @workers&.each do |worker|
        puts "[Consumer] Closing consumer for #{worker[:queue]}"
        worker[:consumer]&.cancel
      end

      sleep 2 if messages_in_flight?

      @channel&.close
      Rabbit::Connection.close

      puts "[Consumer] Shutdown completed"
    end

    def process_message(channel, delivery_info, body, worker_class, queue_name)
      retry_count = 0

      begin
        payload = safe_json_parse(body)
        worker_class.new.work(payload)
        channel.ack(delivery_info.delivery_tag)
        puts "[SUCCESS] Processed message from #{queue_name}"

      rescue => e
        retry_count += 1

        if retry_count <= MAX_RETRIES && !@shutdown
          delay = 2 ** retry_count
          puts "[RETRY] #{retry_count}/#{MAX_RETRIES} for #{queue_name}: #{e.message}. Retrying in #{delay}s"
          sleep(delay)
          retry
        else
          puts "[FATAL] Failed after #{MAX_RETRIES} retries for #{queue_name}: #{e.message}"
          channel.reject(delivery_info.delivery_tag, false)
        end
      end
    end

    def safe_json_parse(body)
      JSON.parse(body)
    rescue JSON::ParserError
      { "error" => "Invalid JSON", "raw_body" => body[0..100] }
    end

    def messages_in_flight?
      false
    end
  end
end
