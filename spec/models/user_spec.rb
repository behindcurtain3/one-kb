require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'content validation' do
    let(:user) { User.new(password: 'password', subdomain: 'test') }

    it 'allows valid content' do
      user.content = '<p>Hello, world!</p>'
      expect(user).to be_valid
    end

    it 'disallows content exceeding 1 kilobyte' do
      user.content = 'a' * 1025
      expect(user).not_to be_valid
      expect(user.errors[:content]).to include('is too long (maximum is 1024 bytes)')
    end

    context 'disallows external resources' do
      it 'rejects <script> tags' do
        user.content = '<script>alert("Hello");</script>'
        expect(user).not_to be_valid
        expect(user.errors[:content]).to include('contains disallowed elements')
      end

      it 'rejects <link> tags' do
        user.content = '<link rel="stylesheet" href="styles.css">'
        expect(user).not_to be_valid
        expect(user.errors[:content]).to include('contains disallowed elements')
      end

      it 'rejects <iframe> tags' do
        user.content = '<iframe src="https://example.com"></iframe>'
        expect(user).not_to be_valid
        expect(user.errors[:content]).to include('contains disallowed elements')
      end

      it 'rejects src attributes' do
        user.content = '<img src="image.jpg">'
        expect(user).not_to be_valid
        expect(user.errors[:content]).to include('contains disallowed elements')
      end

      it 'rejects href attributes' do
        user.content = '<a href="https://example.com">Link</a>'
        expect(user).not_to be_valid
        expect(user.errors[:content]).to include('contains disallowed elements')
      end
    end
  end

  describe 'subdomain validation' do
    let(:user) { User.new(password: 'password', subdomain: 'test') }

    it 'allows valid subdomains' do
      user.subdomain = 'valid-subdomain'
      expect(user).to be_valid
    end

    it 'disallows subdomains with explicit content' do
      user.subdomain = 'porn-site'
      expect(user).not_to be_valid
      expect(user.errors[:subdomain]).to include('contains prohibited content')
    end

    it 'disallows subdomains with explicit content regardless of case' do
      user.subdomain = 'PORN-site'
      expect(user).not_to be_valid
      expect(user.errors[:subdomain]).to include('contains prohibited content')
    end
  end
end