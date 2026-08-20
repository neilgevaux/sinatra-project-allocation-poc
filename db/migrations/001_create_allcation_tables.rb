Sequel.migration do
  change do
    create_table(:supervisors) do
      primary_key :id
      String :username, unique: true, null: false
      String :first_name, null: false
      String :last_name, null: false
      String :email, unique: true, null: false
      Integer :capacity, default: 1
    end

    create_table(:students) do
      primary_key :id
      String :username, unique: true, null: false
      String :first_name, null: false
      String :last_name, null: false
      String :email, unique: true, null: false
    end

    create_table(:projects) do
      primary_key :id
      String :title, null: false
      String :description
      foreign_key :supervisor_id, :supervisors, null: false, on_delete: :cascade
    end

    create_table(:allocations) do
      primary_key :id
      foreign_key :student_id, :students, null: false, unique: true, on_delete: :cascade
      foreign_key :project_id, :projects, null: false, on_delete: :cascade
    end
  end
end
