class Workspace < ApplicationRecord
  has_many :users
  has_many :tickets
  has_many :activity_logs
end
