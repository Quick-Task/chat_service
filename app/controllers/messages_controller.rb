class MessagesController < ApplicationController
  def create
    message = Message.create!(
      content: params[:content],
      user_id: params[:user_id],
      match_id: params[:match_id]
    )

    render json: message
  end

  def index
    messages = Message.where(match_id: params[:match_id])
    render json: messages
  end
end