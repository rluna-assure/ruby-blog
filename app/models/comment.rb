class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :post

  validates :body, presence: true, unless: :user
  validates :author_name, presence: true, unless: :user

  scope :approved, -> { where(approved: true) }
  scope :pending, -> { where(approved: false) }
  scope :recent_first, -> { order(created_at: :desc) }

  # show autheticated used
  def display_author
    user&.name.presence || author_name
  end
end
