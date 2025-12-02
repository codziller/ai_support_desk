class SummariseTicketJob < ApplicationJob
  queue_as :default

  def perform(ticket_id)
    ticket = Ticket.find(ticket_id)
    summary = LlmClient.new.summarise_ticket(ticket)
    ticket.update!(summary: summary)
  end
end
