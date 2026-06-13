class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      session[:user_id] = @user.id
      redirect_to events_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def my_events
    if current_user.nil?
      redirect_to login_path, alert: "You must log in first."
    else
      @created_events = current_user.events
      @registered_events = current_user.registered_events
    end
  end

  private

  def user_params
    params.require(:user)
          .permit(:name, :email, :password, :password_confirmation)
  end
end