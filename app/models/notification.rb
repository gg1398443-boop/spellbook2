class Notification < ApplicationRecord
  belongs_to :receiver, class_name: "User"
  belongs_to :notifiable, polymorphic: true

  has_many :requests, through: :notifications, source: :notifiable, source_type: "Request"
end
