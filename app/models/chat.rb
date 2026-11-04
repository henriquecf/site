class Chat < ApplicationRecord
  acts_as_chat

  validates :session_id, presence: true

  scope :for_session, ->(session_id) { where(session_id: session_id) }
end
