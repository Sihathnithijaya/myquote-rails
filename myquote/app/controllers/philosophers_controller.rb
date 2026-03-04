class PhilosophersController < ApplicationController
  # Set the @philosopher variable before show, edit, update, destroy actions
  before_action :set_philosopher, only: %i[show edit update destroy]

  # GET /philosophers
  # Display a list of all philosophers
  def index
    @philosophers = Philosopher.all
    # Fetch all philosopher records from the database
  end

  # GET /philosophers/:id
  # Display details for a single philosopher
  def show
    # @philosopher is set by set_philosopher
  end

  # GET /philosophers/new
  # Display a form for creating a new philosopher
  def new
    @philosopher = Philosopher.new
    # Initializes a new Philosopher object
  end

  # GET /philosophers/:id/edit
  # Display a form for editing an existing philosopher
  def edit
    # @philosopher is set by set_philosopher
  end

  # POST /philosophers
  # Create a new philosopher in the database
  def create
    @philosopher = Philosopher.new(philosopher_params)
    # Initialize new philosopher with allowed parameters

    respond_to do |format|
      if @philosopher.save
        # Save successful
        format.html { redirect_to @philosopher, notice: "Philosopher was successfully created." }
        format.json { render :show, status: :created, location: @philosopher }
      else
        # Save failed (validation errors)
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @philosopher.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /philosophers/:id
  # Update an existing philosopher
  def update
    respond_to do |format|
      if @philosopher.update(philosopher_params)
        # Update successful
        format.html { redirect_to @philosopher, notice: "Philosopher was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @philosopher }
      else
        # Update failed (validation errors)
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @philosopher.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /philosophers/:id
  # Delete a philosopher from the database
  def destroy
    @philosopher.destroy! # Delete the record (raises error if fails)

    respond_to do |format|
      format.html { redirect_to philosophers_path, notice: "Philosopher was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

    # Callback: set @philosopher based on params[:id]
    # Used in show, edit, update, destroy actions
    def set_philosopher
      @philosopher = Philosopher.find(params[:id])
    end

    # Strong parameters: allow only trusted fields to prevent mass-assignment vulnerabilities
    def philosopher_params
      params.require(:philosopher).permit(:p_fname, :p_lname, :birth_year, :death_year, :shortbiography)
    end
end
