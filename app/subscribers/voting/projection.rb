# frozen_string_literal: true

module Voting
  class Projection
    def call(event)
      data = event.data
      vote_type = data.fetch(:vote_type, nil)
      unless %w[like dislike].include?(vote_type)
        raise ArgumentError, 'vote_type must be present and valid'
      end

      StoryVote.upsert(
        {
          story_id: data.fetch(:story_id),
          user_id: data.fetch(:user_id),
          vote_type: vote_type,
          created_at: Time.current,
          updated_at: Time.current
        },
        unique_by: [:story_id, :user_id]
      )
    end
  end
end
