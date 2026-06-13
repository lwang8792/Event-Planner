class RegistrationsController < ApplicationController
  def create
    event = Event.find(params[:event_id])

    current_user.registrations.create(event: event)

    redirect_to event
  end

  def destroy
    registration = current_user.registrations.find(params[:id])

    registration.destroy

    redirect_to event_path(registration.event)
  end
end