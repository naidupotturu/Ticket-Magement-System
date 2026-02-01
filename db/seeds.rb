# Clear existing data
Ticket.destroy_all

puts "Creating tickets..."

# Create tickets with due dates
tickets = [
  {
    title: "Add search feature",
    description: "Implement search functionality for tickets in the dashboard.",
    status: "In Progress",
    due_date: Date.parse("2026-02-12"), # realistic milestone date
    tags: "feature,enhancement"
  },
  {
    title: "Add email notifications",
    description: "Send email notifications to assignee and reporter when ticket is updated.",
    status: "Blocked",
    due_date: Date.parse("2026-02-15"),
    tags: "backend,notifications"
  },
  {
    title: "Setup CI/CD pipeline",
    description: "Integrate GitHub Actions for automatic testing and deployment.",
    status: "New",
    due_date: Date.parse("2026-02-20"),
    tags: "devops,automation"
  },
  {
    title: "Improve UI for ticket table",
    description: "Enhance ticket index table with Bootstrap 5 styling and responsive design.",
    status: "In Progress",
    due_date: Date.parse("2026-02-08"),
    tags: "UI,frontend"
  }
]

tickets.each { |t| Ticket.create!(t) }

puts "Created #{Ticket.count} tickets."