Sequel.migration do
  up do
    # Clear out any leftover rows causing constraint conflicts
    self[:student_preferences].delete
    self[:academic_preferences].delete

    students = self[:students].all
    projects = self[:projects].all

    project_rank_counters = Hash.new(0)

    students.each do |student|
      chosen_projects = projects.sample([3, projects.length].min)

      chosen_projects.each_with_index do |project, index|
        # 1. Student preference: guaranteed 1, 2, 3 per student
        self[:student_preferences].insert(
          student_id: student[:id],
          project_id: project[:id],
          rank: index + 1
        )

        # 2. Academic preference: guaranteed 1, 2, 3 per project
        project_rank_counters[project[:id]] += 1
        
        self[:academic_preferences].insert(
          project_id: project[:id],
          student_id: student[:id],
          rank: project_rank_counters[project[:id]]
        )
      end
    end
  end

  down do
    self[:student_preferences].delete
    self[:academic_preferences].delete
  end
end
