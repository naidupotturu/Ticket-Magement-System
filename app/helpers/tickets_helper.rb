module TicketsHelper
  def badge_class(status)
    case status
    when "New" then "bg-success"
    when "In Progress" then "bg-primary"
    when "Blocked" then "bg-warning text-dark"
    when "Completed" then "bg-secondary"
    else "bg-light text-dark"
    end
  end
end
