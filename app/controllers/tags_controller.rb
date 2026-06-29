class TagsController < ApplicationController
  # Atajo legible: /tags/:slug → timeline filtrado por etiqueta.
  def show
    tag = Tag.find_by!(slug: params[:slug])
    redirect_to root_path(tag: tag.slug)
  end
end
