class SyncEventsToStoryJob < ApplicationJob
  queue_as :default

  def perform()
    events = Billetto::Event.fetch_events
    events.each do |event|
      if Story.find_by(event_id: event["id"]).blank?
        Story.insert(
          {
            event_id: event["id"],
            event_object: event["object"],
            state: event["state"],
            title: event["title"],
            description: event["description"],
            image_link: event["image_link"]
          }
        )
      end
    end
  end
end
