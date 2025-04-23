require 'rails_helper'

RSpec.describe SessionsController, type: :controller do
  let(:user) { User.create(password: 'password', subdomain: 'test') }

  describe 'GET #new' do
    it 'returns a success response' do
      get :new
      expect(response).to be_successful
    end
  end

  describe 'POST #create' do
    context 'with valid params' do
      it 'logs in the user' do
        post :create, params: { subdomain: user.subdomain, password: 'password' }
        expect(session[:user_id]).to eq(user.id)
      end

      it 'redirects to the dashboard' do
        post :create, params: { subdomain: user.subdomain, password: 'password' }
        expect(response).to redirect_to(dashboard_path)
      end
    end

    context 'with invalid params' do
      it 'does not log in the user' do
        post :create, params: { subdomain: user.subdomain, password: 'wrong_password' }
        expect(session[:user_id]).to be_nil
      end

      it 're-renders the new template' do
        post :create, params: { subdomain: user.subdomain, password: 'wrong_password' }
        expect(response).to render_template(:new)
      end
    end
  end

  describe 'DELETE #destroy' do
    before { session[:user_id] = user.id }

    it 'logs out the user' do
      delete :destroy
      expect(session[:user_id]).to be_nil
    end

    it 'redirects to the root path' do
      delete :destroy
      expect(response).to redirect_to(root_path)
    end
  end
end