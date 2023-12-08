# spec/controllers/events_controller_spec.rb
require 'rails_helper'

RSpec.describe EventsController, type: :controller do
  let(:user) { create(:user) }
  let(:event) { create(:event, organizer: user) }

  before do
    sign_in user
  end

  describe "GET #index" do
    it "returns a successful response" do
      get :index
      expect(response).to be_successful
    end
  end

  describe "GET #new" do
    it "returns a successful response" do
      get :new
      expect(response).to be_successful
    end
  end

  describe "POST #create" do
    context "with valid params" do
      it "creates a new event" do
        expect {
          post :create, params: { event: attributes_for(:event) }
        }.to change(Event, :count).by(1)
      end

      it "redirects to the created event" do
        post :create, params: { event: attributes_for(:event) }
        expect(response).to redirect_to(event_url(Event.last))
      end
    end

    context "with invalid params" do
      it "returns an unprocessable entity response" do
        post :create, params: { event: attributes_for(:event, name: nil) }
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end    
  end

  describe "GET #show" do
    it "returns a successful response" do
      get :show, params: { id: event.id }
      expect(response).to be_successful
    end
  end

  describe "GET #edit" do
    it "returns a successful response" do
      get :edit, params: { id: event.id }
      expect(response).to be_successful
    end
  end

  describe "PUT #update" do
    context "with valid params" do
      it "updates the event" do
        put :update, params: { id: event.id, event: { name: "Updated Event" } }
        expect(event.reload.name).to eq("Updated Event")
      end

      it "redirects to the updated event" do
        put :update, params: { id: event.id, event: { name: "Updated Event" } }
        expect(response).to redirect_to(event_url(event))
      end
    end

    context "with invalid params" do
      it "returns an unprocessable entity response" do
        put :update, params: { id: event.id, event: { name: nil } }
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe "DELETE #destroy" do
    it "destroys the event" do
      event # Ensure the event exists
      expect {
        delete :destroy, params: { id: event.id }
      }.to change(Event, :count).by(-1)
    end

    it "redirects to the events index" do
      delete :destroy, params: { id: event.id }
      expect(response).to redirect_to(events_url)
    end
  end

  describe "POST #join" do
    it "adds the current user as a joiner to the event" do
      expect {
        post :join, params: { id: event.id }
      }.to change(event.joiners, :count).by(1)
      expect(event.joiners).to include(user)
    end
  end

end
