Rails.application.config.to_prepare do
  event_store = RailsEventStore::Client.new

  Rails.configuration.event_store = event_store
  event_store.subscribe(
    Voting::Projection.new,
    to: [
      Voting::EventLiked,
      Voting::EventDisliked
    ]
  )
end
