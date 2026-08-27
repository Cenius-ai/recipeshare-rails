class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :recipe

  validates :body, presence: true, length: { maximum: 2000 }

  scope :recent, -> { order(created_at: :desc) }

  def author_name
    user.name.presence || user.email.split("@").first
  end
end
