get '/' do
  students = DB[:students].all.map { |student| [student[:id], "#{student[:first_name]} #{student[:last_name]}"] }.to_h

  supervisors = DB[:supervisors].all.map { |supervisor| [supervisor[:id], "#{supervisor[:first_name]} #{supervisor[:last_name]}"] }.to_h
  projects = DB[:projects].to_hash(:id)

  @projects = DB[:projects].all.map do |proj|
    {
      id: proj[:id],
      title: proj[:title],
      supervisor_name: supervisors[proj[:supervisor_id]] || "Unassigned"
    }
  end

  @allocations = DB[:allocations].all.map do |match|
    project = projects[match[:project_id]]
    
    {
      student_name:    students[match[:student_id]],
      project_title:   project[:title],
      supervisor_name: supervisors[project[:supervisor_id]]
    }
  end

  erb :index
end


post '/run-matches' do
  student_prefs = DB[:student_preferences].order(:rank).to_hash_groups(:student_id, :project_id)

  capacities = DB[:supervisors].to_hash(:id, :capacity)
  project_owners = DB[:projects].to_hash(:id, :supervisor_id)

  academic_prefs = {}
  all_academic_prefs = DB[:academic_preferences].all
  
  all_academic_prefs.each do |row|
    project = row[:project_id]
    student = row[:student_id]

    academic_prefs[project] ||= {}
    academic_prefs[project][student] = row[:rank]
  end

  puts "========== ALGORITHM INPUTS =========="
  puts "Students: #{student_prefs.inspect}"
  puts "Academics: #{academic_prefs.inspect}"
  puts "Capacities: #{capacities.inspect}"
  puts "Owners: #{project_owners.inspect}"
  puts "======================================"

  allocator = Allocator.new(student_prefs, academic_prefs, capacities, project_owners)
  final_matches = allocator.allocate_projects

    DB[:allocations].delete

  final_matches.each do |student_id, project_id|
    DB[:allocations].insert(student_id: student_id, project_id: project_id)
  end

  redirect '/'
end
