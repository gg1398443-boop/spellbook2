class User < ApplicationRecord
  include Rails.application.routes.url_helpers

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :notifications, foreign_key: "receiver_id"
  has_many :requests, through: :notifications, source: :notifiable, source_type: "Request"

  has_many :friendships
  has_many :friends, through: :friendships

  has_many :posts, foreign_key: "author_id"
  has_many :texts, through: :posts, source: :postable, source_type: "Text"

  def is_friend_with?(user)
    self.friends.map { |element| element.id }.include?(user.id)
  end

  def get_friendship(user)
    self.friendships.find { |friendship| friendship.friend_id = user.id }
  end

  def get_friendship_path(user)
    side_a = self.get_friendship(user)
    side_b = User.find(user.id).get_friendship(self)
    if side_a
      friendship_path(side_a)
    elsif side_b
      friendship_path(side_b)
    end
  end

  def has_request_from?(user)
    self.requests.any? { |request| request.requestor_id = user.id }
  end

  def get_request(user)
    self.requests.find { |request| request.requestor_id = user.id }
  end

  def get_request_path(user)
    request_path(self.get_request(user).id)
  end
end
