class LlmClient
  def initialize
    @api_key = ENV["OPENAI_API_KEY"]
  end

  def summarise_ticket(ticket)
    # Pseudo code for now - returns a fake summary so the app still works
    # In production, this would make an actual HTTP call to OpenAI API
    "Summary: #{ticket.description.truncate(120)}"
  end
end
