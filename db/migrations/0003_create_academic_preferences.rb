Sequel.migration do
  change do
    rename_table :preferences, :student_preferences

    create_table(:academic_preferences) do
      primary_key :id
      foreign_key :project_id, :projects, null: false, on_delete: :cascade
      foreign_key :student_id, :students, null: false, on_delete: :cascade
      Integer :rank, null: false 
      
      unique [:project_id, :student_id] 
      unique [:project_id, :rank]       
    end
  end
end
