class CommentsController < ApplicationController
  before_action :set_comment, only: %i[edit update destroy]
  before_action :require_login
  before_action :require_owner, only: %i[edit update destroy]

  def create
    @event = Event.find(params[:event_id])
    @comment = @event.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      redirect_to @event, notice: "Comment was successfully added."
    else
      redirect_to @event, alert: "Comment cannot be blank."
    end
  end

  def edit
  end

  def update
    if @comment.update(comment_params)
      redirect_to @comment.event, notice: "Comment was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    event = @comment.event
    @comment.destroy
    redirect_to event, notice: "Comment was successfully deleted."
  end

  private

  def set_comment
    @comment = Comment.find(params[:id])
  end

  def require_login
    if current_user.nil?
      redirect_to login_path, alert: "You must log in first."
    end
  end

  def require_owner
    unless @comment.user == current_user
      redirect_to events_path, alert: "You can only edit or delete your own comments."
    end
  end

  def comment_params
    params.require(:comment).permit(:body)
  end
end