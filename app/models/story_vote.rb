# frozen_string_literal: true

class StoryVote < ApplicationRecord
  belongs_to :user
  belongs_to :story

  enum :vote_type,  %i{like dislike}
end
