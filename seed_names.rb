require 'sequel'

DB = Sequel.sqlite('data/app.db')

# Classical & Literary first names
FIRST_NAMES = %w[
  Aurelius Cassandra Demetrius Thalia Gideon Beatrix 
  Atticus Helena Lysander Penelope Silas Evander 
  Horatio Cordelia Percival Genevieve Tristram Callista
]

# Historical & Philosophical last names
LAST_NAMES = %w[
  Aristotle Montaigne Spinoza Voltaire Erasmus Descartes 
  Socrates Seneca Cicero Lucretius Boethius Ovid
]

# Update Supervisors
supervisors = DB[:supervisors].all
supervisors.each do |sup|
  DB[:supervisors].where(id: sup[:id]).update(
    first_name: FIRST_NAMES.sample,
    last_name:  LAST_NAMES.sample
  )
end

# Update Students
students = DB[:students].all
students.each do |student|
  DB[:students].where(id: student[:id]).update(
    first_name: FIRST_NAMES.sample,
    last_name:  LAST_NAMES.sample
  )
end

puts "Updated #{supervisors.count} supervisors and #{students.count} students!"
