class AdminSessionsController < ApplicationController
  def new
  end

def create
  if params[:password] == "Reithan1995"
    session[:admin] = true
    redirect_to root_path
  else
    flash[:alert] = "Contraseña incorrecta"
    redirect_to login_path
  end
end
  def destroy
    session[:admin] = nil
    redirect_to root_path
  end
end
