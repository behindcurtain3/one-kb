class User < ApplicationRecord
    has_secure_password
    validates :subdomain, presence: true, uniqueness: true, format: { with: /\A[a-z0-9-]+\z/, message: "only allows lowercase letters, numbers, and hyphens" }
    validate :content_size_valid
    validate :content_does_not_contain_disallowed_elements
  
    before_save :sanitize_content
  
    private

    def content_size_valid
      if content.present? && content.bytesize > 1024
        errors.add(:content, 'is too long (maximum is 1024 bytes)')
      end
    end

    def content_does_not_contain_disallowed_elements
      if content.present? && content.match?(/<script|<link|<iframe|src=|href=/)
        errors.add(:content, 'contains disallowed elements')
      end
    end
  
    def sanitize_content
      return if self.content.nil?
      # Remove any script tags or external resources
      self.content = content.gsub(/<script.*?<\/script>|<link.*?>|<iframe.*?<\/iframe>|src=|href=/, '')
    end
  end