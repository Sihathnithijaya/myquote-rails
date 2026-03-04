class UsersController < ApplicationController
  # Set @user before show, edit, update, destroy actions
  before_action :set_user, only: %i[ show edit update destroy ]
  # Require login for all actions except new and create (sign up)
  before_action :require_login, except: [:new, :create]

  # GET /users or /users.json
  # Display list of users (admins only)
  def index
    if logged_in? && is_administrator?
      @users = User.all  # Admins can see all users
    elsif logged_in? && !is_administrator?
      redirect_to userhome_path  # Regular users redirected to their home
    else
      flash[:error] = "You are not authorised to access this resource"
      redirect_to login_path  # Non-logged-in users redirected to login
    end
  end

  # GET /users/1 or /users/1.json
  # Show a single user's details
  def show
    # @user is set by set_user
  end

  # GET /users/new
  # Display form for creating a new user (sign up)
  def new
    @user = User.new
  end

  # GET /users/1/edit
  # Display form for editing an existing user
  def edit
    # @user is set by set_user
  end

  # POST /users or /users.json
  # Create a new user (sign up)
  def create
    @user = User.new(user_params)

    respond_to do |format|
      if @user.save
        # Redirect to login page after successful sign up
        format.html { redirect_to login_path, notice: "Sign up successful. Please log in." }
        format.json { render :show, status: :created, location: @user }
      else
        # Render new form again if validations fail
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /users/1 or /users/1.json
  # Update an existing user
  def update
    respond_to do |format|
      if @user.update(user_params)
        # Update successful, redirect to show page
        format.html { redirect_to @user, notice: "User was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @user }
      else
        # Update failed, render edit form again
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /users/1 or /users/1.json
  # Delete a user
  def destroy
    @user.destroy!  # Delete the user record from the database

    respond_to do |format|
      format.html { redirect_to users_path, notice: "User was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Callback: set @user based on params[:id]
    def set_user
      @user = User.find(params.expect(:id)) # Find the user using id from params
    end

    # Strong parameters: allow only trusted fields
    def user_params
      # Permit only the specified attributes to prevent mass assignment vulnerabilities
      params.require(:user).permit(:fname, :lname, :email, :password, :is_admin, :status)
    end
end
