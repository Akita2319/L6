class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if params[:user][:password] != params[:user][:password_confirmation]
      flash[:notice] = "パスワードが一致しません"
      render :new
      return
    end

    if @user.save
      redirect_to login_path, notice: "登録完了！ログインしてください。"
    else
      render :new
    end
  end

  private

  def user_params
    params.require(:user).permit(:uid, :password, :password_confirmation)
  end
end
