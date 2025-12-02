class User < ApplicationRecord
  belongs_to :workspace
  has_many :tickets
  has_many :activity_logs
end
