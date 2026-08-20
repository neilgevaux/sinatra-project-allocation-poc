get '/' do

  Allocator.new.allocate_projects
  
  @students = DB[:students].all

  erb :index
end
