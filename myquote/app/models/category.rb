class Category < ApplicationRecord
  # A category can have many quote-category associations
  # When a category is deleted, its associated quote_categories are also destroyed
  has_many :quote_categories, dependent: :destroy
  
  # A category can have many quotes through the quote_categories join table
  has_many :quotes, through: :quote_categories
end
