class QuoteCategoriesController < ApplicationController
  # Set @quote_category before show, edit, update, destroy actions
  before_action :set_quote_category, only: %i[show edit update destroy]

  # GET /quote_categories
  # List all quote-category associations
  def index
    @quote_categories = QuoteCategory.all
  end

  # GET /quote_categories/:id
  # Show a single quote-category association
  def show
    # @quote_category is set by set_quote_category
  end

  # GET /quote_categories/new
  # Display form for creating a new quote-category association
  def new
    @quote_category = QuoteCategory.new
  end

  # GET /quote_categories/:id/edit
  # Display form for editing an existing quote-category association
  def edit
    # @quote_category is set by set_quote_category
  end

  # POST /quote_categories
  # Create a new quote-category association
  def create
    @quote_category = QuoteCategory.new(quote_category_params)

    respond_to do |format|
      if @quote_category.save
        # Save successful
        format.html { redirect_to @quote_category, notice: "Quote category was successfully created." }
        format.json { render :show, status: :created, location: @quote_category }
      else
        # Save failed (validation errors)
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @quote_category.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /quote_categories/:id
  # Update an existing quote-category association
  def update
    respond_to do |format|
      if @quote_category.update(quote_category_params)
        # Update successful
        format.html { redirect_to @quote_category, notice: "Quote category was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @quote_category }
      else
        # Update failed
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @quote_category.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /quote_categories/:id
  # Delete a quote-category association
  def destroy
    @quote_category.destroy! # Delete the record

    respond_to do |format|
      format.html { redirect_to quote_categories_path, notice: "Quote category was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

    # Callback: set @quote_category based on params[:id]
    def set_quote_category
      @quote_category = QuoteCategory.find(params[:id])
    end

    # Strong parameters: allow only quote_id and category_id
    def quote_category_params
      params.require(:quote_category).permit(:quote_id, :category_id)
    end
end
