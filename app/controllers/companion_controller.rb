class CompanionsController < ApplicationController
  before_action :authenticate_user!

  def index
    @friends = current_user.user_friends
  end

  def create
    friend = User.find(params[:friend_id])
    current_user.companions.create(friend: friend)
    redirect_to companions_path, notice: "You are now friends with #{friend.email}"
  end

  def destroy
    friend = User.find(params[:friend_id])
    current_user.companions.where(friend: friend).destroy_all
    redirect_to companions_path, notice: "Friend removed."
  end
end
