class User < ApplicationRecord
  # Adds methods to set and authenticate a securely hashed password
  # Requires a `password_digest` column in the users table
  has_secure_password

  # A user can have many quotes
  # When a user is deleted, their quotes are also deleted
  has_many :quotes, dependent: :destroy
end
