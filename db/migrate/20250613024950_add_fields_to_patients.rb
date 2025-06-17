class AddFieldsToPatients < ActiveRecord::Migration[8.0]
  def change
    add_column :patients, :name, :string
    add_column :patients, :age, :integer
    add_column :patients, :phone_no, :string
  end
end
