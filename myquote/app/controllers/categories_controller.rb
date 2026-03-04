class CategoriesController < ApplicationController
  # Run set_category before these actions
  before_action :set_category, only: %i[ show edit update destroy ]

  # GET /categories or /categories.json
  # List all categories

  def index
    @categories = Category.all
  end

  # GET /categories/1 or /categories/1.json
  # Show a single category
  def show
  end

  # GET /categories/new
  # Display form for a new category
  def new
    @category = Category.new
  end

  # GET /categories/1/edit
  # Display form to edit an existing category

  def edit
  end

  # POST /categories or /categories.json
  # Create a new category
  def create
    @category = Category.new(category_params)

    respond_to do |format|
      if @category.save
        format.html { redirect_to @category, notice: "Category was successfully created." } # show the successfully massege when create
        format.json { render :show, status: :created, location: @category }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @category.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /categories/1 or /categories/1.json
  # Update an existing category

  def update
    respond_to do |format|
      if @category.update(category_params)
        format.html { redirect_to @category, notice: "Category was successfully updated.", status: :see_other } #shoew the massage when updated 
        format.json { render :show, status: :ok, location: @category }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @category.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /categories/1 or /categories/1.json
  # Delete a category
  def destroy
    @category.destroy!

    respond_to do |format|
      format.html { redirect_to categories_path, notice: "Category was successfully destroyed.", status: :see_other } # show thw massage when desroyeds
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_category
      @category = Category.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def category_params
      params.expect(category: [ :category_name ])
    end
end
