Sequel.migration do
  change do
    create_table(:preferences) do
      primary_key :id
      foreign_key :student_id, :students, null: false, on_delete: :cascade
      foreign_key :project_id, :projects, null: false, on_delete: :cascade
      Integer :rank, null: false 
      
      unique [:student_id, :project_id] 
      unique [:student_id, :rank]       
    end
  end
end
