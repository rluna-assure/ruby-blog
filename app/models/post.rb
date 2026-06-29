class Post < ApplicationRecord
  include Sluggable
  slug_source :title

  enum :status, { draft: 0, published: 1 }

  belongs_to :user
  belongs_to :category, optional: true

  has_many :taggings, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :tags, through: :taggings

  has_one_attached :cover_image

  validates :title, presence: true
  validates :body, presence: true, if: :published?

  before_save :stamp_published_at

  scope :recent_first, -> { order(published_at: :desc) }
  scope :search, ->(query) {
    where("title ILIKE :q OR body ILIKE :q", q: "%#{sanitize_sql_like(query.to_s)}%")
  }

  def self.filtered_by(category: nil, tag: nil, author: nil)
    scope = all
    scope = scope.joins(:category).where(categories: { slug: category }) if category.present?
    scope = scope.joins(:tags).where(tags: { slug: tag })                 if tag.present?
    scope = scope.where(user_id: author)                                 if author.present?
    scope
  end

  # Resumen: primeras 20 letras del cuerpo, con "…" si hay más (doc 04 / HU-2.1).
  def excerpt
    text = body.to_s
    text.length > 20 ? "#{text.first(20)}…" : text
  end

  private

  def stamp_published_at
    if published? && published_at.blank?
      self.published_at = Time.current
    elsif draft?
      self.published_at = nil
    end
  end
end
