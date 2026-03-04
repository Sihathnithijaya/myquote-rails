class SessionsController < ApplicationController
  def new
  end

  def create
    # Use dig to access nested params safely
    email = params[:email] || params.dig(:user, :email)
    password = params[:password] || params.dig(:user, :password)

    # Check for empty email and password fields
    if email.blank? && password.blank?
      flash.now[:alert] = "Email and Password cannot be empty."
      return render 'new'
    elsif email.blank?
      flash.now[:alert] = "Email cannot be empty."
      return render 'new'
    elsif password.blank?
      flash.now[:alert] = "Password cannot be empty."
      return render 'new'
    end

    # Find user by email
    user = User.find_by(email: email)

    # Authenticate user and check if active
    if user && user.authenticate(password) && user.status == "Active"
      session[:user_id] = user.id
      session[:fname] = user.fname
      session[:is_admin] = user.is_admin

      if session[:is_admin]
        redirect_to admin_path, notice: "Logged in successfully!"
      else
        redirect_to userhome_path, notice: "Logged in successfully!"
      end
    else
      flash.now[:alert] = "Invalid email or password. Please try again."
      render 'new'
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "Logged out successfully!"
  end
end
