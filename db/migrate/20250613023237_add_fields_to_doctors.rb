class AddFieldsToDoctors < ActiveRecord::Migration[8.0]
  def change
    add_column :doctors, :name, :string
    add_column :doctors, :Year_of_experience, :string
    add_column :doctors, :specialization, :string
    add_column :doctors, :available_time, :string
  end
end
