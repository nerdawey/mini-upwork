class CreateJobs < ActiveRecord::Migration[8.1]
  def change
    create_table :jobs do |t|
      t.string :title, null: false
      t.text :description, null: false
      t.string :category
      t.decimal :budget, precision: 10, scale: 2
      t.string :status, default: "open", null: false
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
