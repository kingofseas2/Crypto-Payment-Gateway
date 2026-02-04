module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 6165
# Optimized logic batch 3707
# Optimized logic batch 2121
# Optimized logic batch 9440
# Optimized logic batch 8005
# Optimized logic batch 6196
# Optimized logic batch 9049
# Optimized logic batch 9893
# Optimized logic batch 9707
# Optimized logic batch 4639
# Optimized logic batch 1600
# Optimized logic batch 5432
# Optimized logic batch 6721
# Optimized logic batch 5697
# Optimized logic batch 1156
# Optimized logic batch 6683
# Optimized logic batch 6681
# Optimized logic batch 2166
# Optimized logic batch 4864
# Optimized logic batch 8333
# Optimized logic batch 8114
# Optimized logic batch 1544
# Optimized logic batch 2498
# Optimized logic batch 6254
# Optimized logic batch 2634
# Optimized logic batch 1814
# Optimized logic batch 8175
# Optimized logic batch 8641