class QuotesController < ApplicationController
  # Set @quote before show, edit, update, destroy actions
  before_action :set_quote, only: %i[ show edit update destroy ]
  # Require login for actions except index and show
  before_action :require_login, except: [:index, :show]
  # Only allow the owner of the quote or an admin to edit, update, or destroy
  before_action :require_owner_or_admin, only: %i[ edit update destroy ]

  # GET /quotes or /quotes.json
  # List all public quotes in descending order of creation
  def index
     @quotes = Quote.where(is_public: true).order(created_at: :desc)
  end

  # GET /quotes/1 or /quotes/1.json
  # Show a single quote
  def show
  end

  # GET /quotes/new
  # Display form for creating a new quote
  def new
    @quote = Quote.new
    4.times {@quote.quote_categories.build } # Pre-build 4 category associations
    @quote.build_philosopher                 # Build associated philosopher
  end

  # GET /quotes/1/edit
  # Display form for editing an existing quote
  def edit
    (4 - @quote.quote_categories.size).times { @quote.quote_categories.build} # Ensure 4 category slots
    @quote.build_philosopher if @quote.philosopher.nil?                        # Build philosopher if missing
  end

  # POST /quotes or /quotes.json
  # Create a new quote
  def create
    @quote = Quote.new(quote_params)

    respond_to do |format|
      if @quote.save 
        # Save successful
        format.html { redirect_to @quote, notice: "Quote was successfully created." }
        format.json { render :show, status: :created, location: @quote }
      else
        # Save failed (validation errors), rebuild form associations
        (4 - @quote.quote_categories.size).times { @quote.quote_categories.build}
        @quote.build_philosopher if @quote.philosopher.nil?
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @quote.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /quotes/1 or /quotes/1.json
  # Update an existing quote
  def update
    respond_to do |format|
      if @quote.update(quote_params)
        # Update successful
        format.html { redirect_to @quote, notice: "Quote was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @quote }
      else
        # Update failed
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @quote.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /quotes/1 or /quotes/1.json
  # Delete a quote
  def destroy
    @quote.destroy! # Delete the record

    respond_to do |format|
      format.html { redirect_to @quote, notice: "Quote was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Callback: set @quote based on params[:id]
    def set_quote
      @quote = Quote.find(params.expect(:id))
    end

    # Strong parameters: allow only trusted fields
    def quote_params
      params.require(:quote).permit(
        :quote_text, :publication_year, :commet, :is_public, :user_id, 
        philosopher_attributes: [:p_fname, :p_lname, :birth_year, :death_year, :shortbiography],
        quote_categories_attributes: [:category_id, :id, :_destroy]
      )
    end

    # Ensure that only the owner of the quote or an admin can perform certain actions
    def require_owner_or_admin
      unless logged_in? && (is_administrator? || @quote.user == current_user)
        flash[:alert] = "You are not authorised to perform that action."
        redirect_to @quote, status: :see_other
      end
    end
end
