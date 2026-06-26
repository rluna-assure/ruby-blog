class User < ApplicationRecord
  has_secure_password

  enum :role, { user: 0, author: 1, admin: 2 }
  has_many :posts, dependent: :restrict_with_error
  has_many :comments, dependent: :nullify

  validates :name, presence: true
  validates :email, presence: true,
              uniqueness: true,
              format: { with: URI::MailTo::EMAIL_REGEXP }

  normalizes :email, with: ->(mail) { mail.strip.downcase }

  scope :active, -> { where(active: true) }

  def display_name
    name
  end
end
