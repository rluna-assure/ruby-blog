class Tag < ApplicationRecord
  include Sluggable
  slug_source :name

  has_many :taggings, dependent: :destroy
  has_many :posts, through: :taggings

  validates :name, presence: true, uniqueness: { case_sensitive: false }
end
