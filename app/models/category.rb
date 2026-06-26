class Category < ApplicationRecord
  include Sluggable
  slug_source :name

  has_many :posts, dependent: :nullify

  validates :name, presence: true, uniqueness: { case_sensitive: false }
end
