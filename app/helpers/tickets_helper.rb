module TicketsHelper
  def status_badge_class(status)
    case status
    when "open"
      "bg-blue-100 text-blue-800"
    when "in_progress"
      "bg-yellow-100 text-yellow-800"
    when "resolved"
      "bg-green-100 text-green-800"
    when "closed"
      "bg-gray-100 text-gray-800"
    else
      "bg-gray-100 text-gray-800"
    end
  end

  def priority_badge_class(priority)
    case priority
    when "low"
      "bg-gray-100 text-gray-800"
    when "medium"
      "bg-blue-100 text-blue-800"
    when "high"
      "bg-orange-100 text-orange-800"
    when "critical"
      "bg-red-100 text-red-800"
    else
      "bg-gray-100 text-gray-800"
    end
  end
end
