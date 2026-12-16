class Like < ApplicationRecord
  validates :likable_id, uniqueness: { scope: [ :likable_type, :user ] }

  belongs_to :user
  belongs_to :likable, polymorphic: true
end
