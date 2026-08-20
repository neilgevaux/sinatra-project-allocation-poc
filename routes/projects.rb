get '/projects' do
  
  @projects = DB[:projects].all

  erb :projects
end
