require 'rails_helper'

RSpec.describe "Tickets", type: :request do
  let(:workspace) { Workspace.create!(name: 'Test Workspace') }
  let(:user) { workspace.users.create!(name: 'Test User', email: 'test@example.com') }

  before do
    # Simulate login by setting session
    post sessions_path, params: { email: user.email }
  end

  describe "GET /tickets" do
    it "returns a successful response" do
      get tickets_path
      expect(response).to be_successful
    end
  end

  describe "POST /tickets" do
    it "creates a new ticket" do
      expect {
        post tickets_path, params: {
          ticket: {
            title: 'New Test Ticket',
            description: 'This is a test description',
            status: 'open',
            priority: 'high'
          }
        }
      }.to change(Ticket, :count).by(1)

      expect(response).to have_http_status(:redirect)

      new_ticket = Ticket.last
      expect(new_ticket.title).to eq('New Test Ticket')
      expect(new_ticket.workspace).to eq(workspace)
      expect(new_ticket.user).to eq(user)
    end

    it "creates an activity log when ticket is created" do
      expect {
        post tickets_path, params: {
          ticket: {
            title: 'New Test Ticket',
            description: 'This is a test description',
            status: 'open',
            priority: 'high'
          }
        }
      }.to change(ActivityLog, :count).by(1)

      activity_log = ActivityLog.last
      expect(activity_log.action).to eq('ticket_created')
      expect(activity_log.workspace).to eq(workspace)
      expect(activity_log.user).to eq(user)
    end
  end
end
