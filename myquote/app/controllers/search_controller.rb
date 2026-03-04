class SearchController < ApplicationController
  # GET /search
  # Search quotes by category name
  def index
    category_query = params[:category_query]  # Get the search term from params
    if category_query.present?
      # Find quotes that belong to categories matching the search term
      # Use joins to include quote_categories and categories, and distinct to avoid duplicates
      @quotematch = Quote.joins(:quote_categories, :categories).where("categories.category_name LIKE ?", "%#{category_query}%").distinct
    end
  end
end

