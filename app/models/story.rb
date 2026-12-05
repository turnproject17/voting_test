# frozen_string_literal: true

class Story < ApplicationRecord
  has_many :story_votes, dependent: :destroy
  
  has_many :liked_story_votes,
           -> { where(vote_type: 'like') },
           class_name: 'StoryVote'

  has_many :disliked_story_votes,
           -> { where(vote_type: 'dislike') },
           class_name: 'StoryVote'
end
