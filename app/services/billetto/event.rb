
# frozen_string_literal: true

module Billetto
  class Event
    class << self
      def fetch_events(params = {})
        event_service.send(:fetch_events, params)['data']
      end

      def fetch_event(event_id)
        event_service.send(:fetch_event, event_id)
      end

      private

      def event_service
        @event_service ||= new
      end
    end

    private

    def initialize(client: Client.new)
      @client = client
    end

    def fetch_events(params = {})
      @client.get("/events", params)
    end

    def fetch_event(event_id)
      @client.get("/events/#{event_id}")
    end
  end
end
