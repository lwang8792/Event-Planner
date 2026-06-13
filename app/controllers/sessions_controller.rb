class SessionsController < ApplicationController
  def new
  end

  def create
    if params[:email].blank? || params[:password].blank?
      flash.now[:alert] = "Email and Password cannot be blank"
      render :new, status: :unprocessable_entity
      return
    end

    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to events_path, notice: "Logged in!"
    else
      flash.now[:alert] = "Invalid email or password"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "Logged out!"
  end
end