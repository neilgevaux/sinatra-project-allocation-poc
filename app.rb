require 'sinatra'
require 'sinatra/reloader' if development?
require 'sequel'
require 'fileutils'

FileUtils.mkdir_p('data')
DB = Sequel.connect(ENV.fetch('DATABASE_URL', 'sqlite://data/app.db'))

# Load the lib directory with the Allocator class
Dir['./lib/*.rb'].each { |file| require file }

# The reloader will automatically watch these files because they are required here
Dir['./routes/*.rb'].each { |file| require file }
