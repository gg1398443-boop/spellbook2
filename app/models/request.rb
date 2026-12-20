class Request < ApplicationRecord
  belongs_to :requestor, class_name: "User"
  has_one :notification, as: :notifiable

  accepts_nested_attributes_for :notification
end
