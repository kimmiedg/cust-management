class CreateCustomers < ActiveRecord::Migration[8.0]
  def change
    create_table :customers do |t|
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.date :birthdate, null: false
      t.string :phone_number, null: false

      t.timestamps
    end

    # Indexed for future search via phone
    add_index :customers, :phone_number, unique: true
  end
end
