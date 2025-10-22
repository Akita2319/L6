class TweetsController < ApplicationController
  def create
    if current_user
      @tweet = current_user.tweets.build(tweet_params)
      if @tweet.save
        redirect_to root_path
      else
        render "top/main"
      end
    else
      redirect_to login_path, notice: "ログインしてください"
    end
  end

  def destroy
    tweet = Tweet.find(params[:id])
    tweet.destroy
    redirect_to root_path
  end

  private

  def tweet_params
    params.require(:tweet).permit(:content)
  end
end
