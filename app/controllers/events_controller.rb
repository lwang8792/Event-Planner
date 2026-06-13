class EventsController < ApplicationController
  before_action :set_event, only: %i[ show edit update destroy ]
  before_action :require_login, except: %i[ index show ]
  before_action :require_owner, only: %i[ edit update destroy ]

  # GET /events
  def index
    @categories = Category.all

    if params[:category_id].present?
      @events = Event.where(category_id: params[:category_id])
    else
      @events = Event.all
    end
  end
  
  # GET /events/1
  def show
  end

  # GET /events/new
  def new
    @event = Event.new
  end

  # GET /events/1/edit
  def edit
  end

  # POST /events
  def create
    @event = current_user.events.build(event_params)

    if @event.save
      redirect_to @event, notice: "Event was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /events/1
  def update
    if @event.update(event_params)
      redirect_to @event, notice: "Event was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /events/1
  def destroy
    @event.destroy
    redirect_to events_path, notice: "Event was successfully deleted."
  end

  private

  def set_event
    @event = Event.find(params[:id])
  end

  def require_login
    if current_user.nil?
      redirect_to login_path, alert: "You must log in first."
    end
  end

  def require_owner
    unless @event.user == current_user
      redirect_to events_path, alert: "You can only edit or delete your own events."
    end
  end

  def event_params
    params.require(:event).permit(
      :title,
      :description,
      :location,
      :event_date,
      :start_time,
      :end_time,
      :capacity,
      :category_id
    )
  end
end