class Event < ApplicationRecord
  belongs_to :organizer, class_name: 'User'
  has_many :event_participations
  has_many :joiners, through: :event_participations, source: :user
end