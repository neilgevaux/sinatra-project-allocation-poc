class Allocator
  def initialize
    @student_data = DB[:students].all
    @supervisor_data = DB[:supervisors].all
    @project_data = DB[:projects].all
    @preference_data = DB[:preferences].all
  end

  def allocate_projects

    # Here we need to get the database rows and force them into hashes that the algo likes
    student_prefs = {}

    @student_data.each do |student|
      student_prefs[student[:id]] = []
      puts student_prefs
    end
  end
end

Allocator.new.allocate_projects
