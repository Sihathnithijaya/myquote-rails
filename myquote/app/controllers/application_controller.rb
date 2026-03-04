class ApplicationController < ActionController::Base
    # Make these methods available in views as well as controllers
    helper_method :current_user, :logged_in?, :is_administrator?

    # Returns the currently logged-in user, if any
    # Memoizes the result to avoid multiple database calls

    def current_user
        @current_user ||= User.find_by(id: session[:user_id])
    end
    # Returns true if a user is logged in, false otherwise
    def logged_in?
        !current_user.nil?
    end
    # Returns true if the current session belongs to an administrator
    def is_administrator?
        session[:is_admin]
    end      

private
      # Ensures the user is logged in before accessing certain actions

    def require_login
        unless logged_in?
        flash[:error] = "You are not permitted to access this resource" # show the error massage
        redirect_to login_path # Redirect to loging page
        end
    end
end