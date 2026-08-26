class Allocator
  def initialize(student_prefs, academic_prefs, capacities, project_owners)
    @student_prefs = student_prefs
    @academic_prefs = academic_prefs
    @capacities = capacities
    @project_owners = project_owners
  end

  def allocate_projects
    # We need to start with all students unallocated
    unallocated_students = @student_prefs.keys

    supervisor_engagements = Hash.new { |hash, key| hash[key] = [] }

    student_projects = {}

    count = Hash.new(0)

    while unallocated_students.any?
      student = unallocated_students.first

      times_student_proposed = count[student]

      # Need to exit if a student runs out of choices, e.g. only has 3 choices but the loop needs to go back for a 4th (which will be nil)
      if times_student_proposed >= @student_prefs[student].length
        unallocated_students.shift
        next
      end

      preferred_project = @student_prefs[student][times_student_proposed]
      supervisor = @project_owners[preferred_project]

      count[student] += 1

      occupied_slots = supervisor_engagements[supervisor]
      capacity = @capacities[supervisor]

      if occupied_slots.length <= capacity
        occupied_slots << student
        student_projects[student] = preferred_project
        unallocated_students.shift
      else
        sorted_students = occupied_slots.sort_by do |s|
          project = student_projects[s]
          @academic_prefs[project][s] || 9999 # This looks up the academics' rank for the student, if there is no rank we assign 9999 so they are bottom of the list
        end
        last_ranked_student = sorted_students.last
        last_ranked_project = student_projects[last_ranked_student]

        weakest_student_rank = @academic_prefs[last_ranked_project][last_ranked_student] || 9999
        new_student_rank = @academic_prefs[preferred_project][student] || 9999

        if new_student_rank < weakest_student_rank
          occupied_slots.delete[last_ranked_student]

          occupied_slots << student
          student_projects[student] = preferred_project

          unallocated_students.shift
          unallocated_students.unshift(last_ranked_student)
        end
      end
    end
      student_projects
  end
end
