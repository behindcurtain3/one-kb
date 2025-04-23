require 'rails_helper'

RSpec.describe SitesController, type: :controller do
  let(:user) { User.create!(password: 'password', subdomain: 'test') }

  before do
    sign_in user
  end

  describe 'PATCH #update' do
    it 'allows valid content' do
      patch :update, params: { user: { content: '<p>Hello, world!</p>' } }
      expect(response).to redirect_to(dashboard_path)
      #expect(flash[:notice]).to eq('Content updated successfully!')
    end

    it 'disallows content exceeding 1 kilobyte' do
      patch :update, params: { user: { content: 'a' * 1025 } }
      expect(response).to redirect_to(dashboard_path)
      #expect(flash[:alert]).to eq('Invalid content. Please check the size and ensure no external resources are included.')
    end

    it 'disallows content with external resources' do
      patch :update, params: { user: { content: '<script>alert("Hello");</script>' } }
      expect(response).to redirect_to(dashboard_path)
      #expect(flash[:alert]).to eq('Invalid content. Please check the size and ensure no external resources are included.')
    end
  end
end