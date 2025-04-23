class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(subdomain: params[:subdomain])
    if user && user.authenticate(params[:password])
      log_in(user)
      redirect_to dashboard_path
    else
      flash.now[:alert] = 'Invalid name or password'
      render :new
    end
  end

  def destroy
    log_out
    redirect_to root_path
  end
end