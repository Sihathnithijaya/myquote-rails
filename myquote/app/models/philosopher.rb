class Philosopher < ApplicationRecord
  # A philosopher can have many quotes
  # This sets up a one-to-many relationship between Philosopher and Quote
  has_many :quotes
end
