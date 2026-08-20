require 'sequel'

# Connect to the database
DB = Sequel.connect(ENV.fetch('DATABASE_URL', 'sqlite://data/app.db'))

puts "Clearing old data..."
DB[:allocations].delete
DB[:projects].delete
DB[:students].delete
DB[:supervisors].delete

# Helper to generate '123abc' style usernames
def generate_username
  numbers = rand(100..999).to_s
  letters = ('a'..'z').to_a.sample(3).join
  "#{numbers}#{letters}"
end

# Highly fictitious name pools to avoid PII
FIRST_NAMES = %w[Xylar Zygon Vesper Qwerty Fjord Blip Zenith Klyntar Quasar Glyph]
LAST_NAMES = %w[Nebulon Flux Tronix Vortex Shimmer Glimmer Pumpernickel Snipe Splat Quack]

puts "Seeding Supervisors and Projects..."
5.times do
  first = FIRST_NAMES.sample
  last = LAST_NAMES.sample
  uname = generate_username
  
  supervisor_id = DB[:supervisors].insert(
    username: uname,
    first_name: first,
    last_name: last,
    email: "#{first.downcase}.#{last.downcase}.#{uname}@fictional-uni.test",
    capacity: rand(2..4)
  )

  # Give each supervisor 2 projects
  2.times do |i|
    DB[:projects].insert(
      supervisor_id: supervisor_id,
      title: "Project #{first} #{i + 1}: Study of #{LAST_NAMES.sample}",
      description: "A highly theoretical analysis."
    )
  end
end

puts "Seeding Students..."
10.times do
  first = FIRST_NAMES.sample
  last = LAST_NAMES.sample
  uname = generate_username
  
  DB[:students].insert(
    username: uname,
    first_name: first,
    last_name: last,
    email: "#{first.downcase}.#{last.downcase}.#{uname}@fictional-student.test"
  )
end

puts "Database seeded successfully!"
