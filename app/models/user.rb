class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :notifications, foreign_key: "receiver_id"
  has_many :requests, through: :notifications, source: :notifiable, source_type: "Request"

  has_many :friendships
  has_many :friends, through: :friendships

  def is_friend_with?(user)
    self.friends.include?(user)
  end

  def get_friendship(user)
    self.friendships.find {|friendship| friendship.friend_id = user.id}
  end

  def get_friendship_path(user)
    friendship_path(self.get_friendship(user).id)
  end

  def has_request_from?(user)
    self.requests.any? {|request| request.requestor_id = user.id}
  end

  def get_request(user)
    self.requests.find {|request| request.requestor_id = user.id}
  end

  def get_request_path(user)
    request_path(self.get_request(user).id)
  end
end
