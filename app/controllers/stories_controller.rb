# frozen_string_literal: true

class StoriesController < ApplicationController

  def index
    if current_user.present?
      @stories = Story.includes(:story_votes).all
    else
      redirect_to '/'
    end
  end

  def vote
    @story = Story.find(params[:id])
    
    Rails.configuration.event_store.publish(
     Voting::EventDisliked.new( data: {
      story_id: params[:id],
      user_id: current_user.id,
      vote_type: params[:vote_type]
     })
    )
    
    redirect_to stories_path, notice: 'Vote submitted successfully'
  rescue ArgumentError => e
    redirect_to stories_path, alert: e.message
  end
end
