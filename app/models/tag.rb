class Tag < ApplicationRecord
  include Sluggable
  slug_source :name

  # belongs_to :taggings
  has_many :posts, dependent: :destroy
  has_many :posts, through: :taggings

  validated :name, presence: true, uniqueness: { case_sensitive: false }
end
