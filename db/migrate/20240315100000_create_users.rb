class CreateUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :users do |t|
      t.string :name, null: false
      t.string :password_digest
      t.integer :role, default: 0
      t.string :phone
      t.text :address

      t.timestamps

    end
  end
end
