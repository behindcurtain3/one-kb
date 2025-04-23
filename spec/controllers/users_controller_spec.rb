require 'rails_helper'

RSpec.describe UsersController, type: :controller do
  describe 'GET #new' do
    it 'returns a success response' do
      get :new
      expect(response).to be_successful
    end
  end

  describe 'POST #create' do
    context 'with valid params' do
      let(:valid_attributes) {
        { user: { password: 'password', password_confirmation: 'password', subdomain: 'newuser' } }
      }

      it 'creates a new User' do
        expect {
          post :create, params: valid_attributes
        }.to change(User, :count).by(1)
      end

      it 'logs in the new user' do
        post :create, params: valid_attributes
        expect(session[:user_id]).to eq(User.last.id)
      end

      it 'redirects to the dashboard' do
        post :create, params: valid_attributes
        expect(response).to redirect_to(dashboard_path)
      end
    end

    context 'with invalid params' do
      let(:invalid_attributes) {
        { user: { password: 'password', password_confirmation: 'different', subdomain: 'newuser', content: 'Hello' } }
      }

      it 'does not create a new User' do
        expect {
          post :create, params: invalid_attributes
        }.to change(User, :count).by(0)
      end

      it 're-renders the new template' do
        post :create, params: invalid_attributes
        expect(response).to render_template(:new)
      end
    end
  end
end