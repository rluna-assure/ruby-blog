class CategoriesController < ApplicationController
  # Atajo legible: /categories/:slug → timeline filtrado por categoría.
  def show
    category = Category.find_by!(slug: params[:slug])
    redirect_to root_path(category: category.slug)
  end
end
