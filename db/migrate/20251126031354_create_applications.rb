class CreateApplications < ActiveRecord::Migration[8.1]
  def change
    create_table :applications do |t|
      t.references :job, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.text :message, null: false
      t.string :status, default: "pending", null: false

      t.timestamps
    end

    add_index :applications, [ :job_id, :user_id ], unique: true
  end
end
