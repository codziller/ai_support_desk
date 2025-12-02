# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

workspace = Workspace.find_or_create_by!(name: "Demo Workspace")
user = workspace.users.find_or_create_by!(email: "demo@example.com") do |u|
  u.name = "Demo User"
end

10.times do |i|
  workspace.tickets.find_or_create_by!(title: "Sample ticket #{i}") do |t|
    t.description = "Something is broken in the system #{i}"
    t.status = "open"
    t.priority = %w[low medium high critical].sample
    t.user = user
  end
end

puts "Seeded #{workspace.tickets.count} tickets for #{workspace.name}"
