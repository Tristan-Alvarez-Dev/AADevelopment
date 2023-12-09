module Api
  module V1
class EventsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event, only: %i[ show edit update destroy join ]
  
  def index
    @events = Event.all
    render 'index'
  end

  def show
    render 'show'
  end

  def new
    @event = current_user.organized_events.new
  end

  def create
    @event = current_user.organized_events.new(event_params)

    respond_to do |format|
      if @event.save
        format.html { redirect_to api_v1_events_url(@event), notice: "Event was successfully created." }
        format.json { render :show, status: :created, location: @event }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end

    @event.joiners << current_user
  end

  def update
    respond_to do |format|
      if @event.update(event_params)
        format.html { redirect_to api_v1_events_url(@event), notice: "Event was successfully updated." }
        format.json { render :show, status: :ok, location: @event }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @event.destroy!

    respond_to do |format|
      format.html { redirect_to api_v1_events_url, notice: "Event was successfully deleted." }
      format.json { head :no_content }
    end
  end

  def join
    @event.joiners << current_user

    redirect_to api_v1_event_path(@event)
  end

  private

    def set_event
      @event = Event.find(params[:id])
    end

    def event_params
      params.require(:event).permit(:name, :description, :date, :location, :organizer)
    end
end
end
end
