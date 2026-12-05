# frozen_string_literal: true

class ApplicationController < ActionController::Base
  include Clerk::Authenticatable

  before_action :create_user_record
  helper_method :current_user
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  # allow_browser versions: :modern

  def create_user_record
    if clerk.user?
      User.where(user_id: clerk.user.id, first_name: clerk.user.first_name, last_name: clerk.user.last_name).first_or_create
    end
  end

  def current_user
    @current_user ||= if clerk.user?
      User.find_by(user_id: clerk.user.id)
    end
  end
end
