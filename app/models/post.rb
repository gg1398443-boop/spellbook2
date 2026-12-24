class Post < ApplicationRecord
  belongs_to :author, class_name: "User"
  belongs_to :postable, polymorphic: true
  
  has_many :texts, through: :posts, source: :postable, source_type: "Text"
end
