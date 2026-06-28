module Sluggable
  extend ActiveSupport::Concern

  included do # include directly to model
    before_validation :generate_slug
    validates :slug, presence: true, uniqueness: true
  end

  class_methods do
    def slug_source(attribute)
      @slug_source = attribute
    end

    def slug_source_attribute
      @slug_source || :name
    end
  end

  # url amigables: /posts/titulo-post en lugar de /posts/1
  def to_param
    slug
  end

  private

  def generate_slug
    return if slug.present?

    value = public_send(self.class.slug_source_attribute) # public_send dynamic call
    self.slug = value.parameterize if value.present?
  end
end
