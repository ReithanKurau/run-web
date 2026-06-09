class ApplicationController < ActionController::Base
  helper_method :admin?

  def admin?
    session[:admin]
  end

  def require_admin
    redirect_to root_path unless admin?
  end
end
