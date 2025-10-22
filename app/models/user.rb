class User < ApplicationRecord
  has_secure_password

  has_many :tweets, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_one :profile, dependent: :destroy

  # いいね機能
  def like(tweet)
    likes.create(tweet_id: tweet.id)
  end

  def unlike(tweet)
    likes.find_by(tweet_id: tweet.id)&.destroy
  end

  def liked?(tweet)
    likes.exists?(tweet_id: tweet.id)
  end
end
