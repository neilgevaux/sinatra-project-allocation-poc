require 'sequel'

desc "Reset allocations table"
task :reset do
  DB = Sequel.sqlite('data/app.db')
  DB[:allocations].delete
  puts "Allocations reset successfully"
end
