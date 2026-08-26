# Think of a uni hall where supervisors each have a desk, with a number of empty chairs representing their capacity.
# Students are massed in the hall, they each have a list with their preferences.
# Students go up to the supervisor of their top choice, and say they want this project. If there are less students than chairs, they are provisionally accepted.
# If a supe has e.g. 5 students for 2 chairs, they pick their faves and send the others away.
# If a student goes to a supe that has a provisionally accepted student, but the supe prefers the new student, the supe can dump the old one and pick the new one.

class Allocator
  def initialize(supervisors, students, capacities)
    @supervisors = supervisors
    @students = students
    @capacities = capacities
    @pairings = {}
  end

  def allocate
    unallocated_students = @students.keys

    supervisors_student_rankings = {}
    @supervisors.each do |k, v|
      supervisors_student_rankings[k] = v.each_with_index.to_h
    end

    current_engagements = Hash.new { |hash, key| hash[key] = [] }

    count = Hash.new(0)

    while unallocated_students.any?
      student = unallocated_students.first

      times_student_proposed = count[student]


      # Need to exit if a student runs out of choices, e.g. only has 3 choices but the loop needs to go back for a 4th (which will be nil)
      if times_student_proposed >= @students[student].length
        unallocated_students.shift
        next
      end

      preferred_supervisor = @students[student][times_student_proposed]

      count[student] += 1

      occupied_slots = current_engagements[preferred_supervisor]
      capacity = @capacities[preferred_supervisor]

      if occupied_slots.length < capacity
        current_engagements[preferred_supervisor] << student
        unallocated_students.shift
      else 
        sorted_student_rankings = occupied_slots.sort_by do |s|
          supervisors_student_rankings[preferred_supervisor][s]
        end

        last_ranked_student = sorted_student_rankings.last
        weakest_student_rank = supervisors_student_rankings[preferred_supervisor][last_ranked_student]
        new_student_rank = supervisors_student_rankings[preferred_supervisor][student]

        if new_student_rank < weakest_student_rank
          occupied_slots.delete(last_ranked_student)

          occupied_slots << student
          unallocated_students.shift
          unallocated_students.unshift(last_ranked_student)
        end
      end
    end

    puts current_engagements

    current_engagements
  end
end
