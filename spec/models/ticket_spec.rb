require 'rails_helper'

RSpec.describe Ticket, type: :model do
  describe 'associations' do
    it { should belong_to(:workspace) }
    it { should belong_to(:user) }
  end

  describe 'constants' do
    it 'defines STATUSES' do
      expect(Ticket::STATUSES).to eq(%w[open in_progress resolved closed])
    end

    it 'defines PRIORITIES' do
      expect(Ticket::PRIORITIES).to eq(%w[low medium high critical])
    end
  end

  describe 'validations' do
    let(:workspace) { Workspace.create!(name: 'Test Workspace') }
    let(:user) { workspace.users.create!(name: 'Test User', email: 'test@example.com') }

    it 'creates a valid ticket with all required attributes' do
      ticket = workspace.tickets.new(
        title: 'Test Ticket',
        description: 'This is a test description',
        status: 'open',
        priority: 'low',
        user: user
      )

      expect(ticket.save).to be true
      expect(ticket.title).to eq('Test Ticket')
      expect(ticket.status).to eq('open')
      expect(ticket.priority).to eq('low')
    end
  end
end
