class HomeController < ApplicationController
  # GET /
  # Display latest 10 public quotes with their philosophers
  def index
    @quotes = Quote.includes(:philosopher).where(is_public: true).order(created_at: :desc).take(10)
    # eager load philosophers to avoid N+1 queries
    # only public quotes
    # newest first
    # limit to 10 quotes
  end

  # GET /uquotes
  # Display all quotes created by the currently logged-in user
  
  def uquotes
    @quotes = Quote.includes(:philosopher).where(user_id: session[:user_id]).order(created_at: :desc)
     # eager load philosophers
     # filter by current user
     # newest first
  end

end

