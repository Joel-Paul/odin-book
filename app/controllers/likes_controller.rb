class LikesController < ApplicationController
  before_action :get_likable, only: [ :create ]
  before_action :authenticate_user!

  def create
    @like = Like.create(user: current_user, likable: @likable)
    redirect_back_or_to posts_url
  end

  def destroy
    @like = Like.find params[:id]
    @like.destroy
    redirect_back_or_to posts_url
  end

  private

  def get_likable
    @likable = params[:likable_type].constantize.find(params[:likable_id])
  end
end
