class Quote < ApplicationRecord
  # Each quote belongs to a user
  belongs_to :user
  
  # Ensure that the text of the quote is always present
  validates :quote_text, presence: true

  # A quote can optionally belong to a philosopher
  belongs_to :philosopher, optional: true

  # A quote can have many quote-category associations
  # When a quote is deleted, its associated quote_categories are also destroyed
  has_many :quote_categories, dependent: :destroy
  
  # A quote can have many categories through the join table quote_categories
  has_many :categories, through: :quote_categories

  # Allow nested attributes for quote_categories in forms
  # Reject empty attributes and allow deletion
  accepts_nested_attributes_for :quote_categories, reject_if: :all_blank, allow_destroy: true
  
  # Allow nested attributes for philosopher in forms
  accepts_nested_attributes_for :philosopher

  # Ensure that at least one category is associated with a quote
  validates :quote_categories, presence: true
end
