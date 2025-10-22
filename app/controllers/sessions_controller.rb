class SessionsController < ApplicationController
  def create
    user = User.find_by(uid: params[:uid])
    if user&.authenticate(params[:pass])
      session[:user_id] = user.id
      redirect_to root_path
    else
      flash[:alert] = "IDまたはパスワードが違います"
      render :new
    end
  end

  def destroy
    session.delete(:user_id)
    redirect_to root_path
  end
end
