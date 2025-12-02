class Ticket < ApplicationRecord
  belongs_to :workspace
  belongs_to :user

  STATUSES = %w[open in_progress resolved closed]
  PRIORITIES = %w[low medium high critical]
end
