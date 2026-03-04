class QuoteCategory < ApplicationRecord
  # Each quote-category association belongs to a single quote
  belongs_to :quote
  
  # Each quote-category association belongs to a single category
  belongs_to :category

  # Ensure that a category is always assigned for this association
  validates :category_id, presence: true
end
