class SitesController < ApplicationController
  before_action :authenticate_user!

  def update
    if @current_user.update(user_params)
      save_content_to_file
      redirect_to dashboard_path
    else
      redirect_to dashboard_path
    end
  end

  private

  def user_params
    params.require(:user).permit(:content)
  end

  def save_content_to_file
    file_path = Rails.root.join('public', 'sites', "#{@current_user.subdomain}.html")
    File.write(file_path, @current_user.content)
  end
end