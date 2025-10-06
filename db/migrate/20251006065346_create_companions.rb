class CreateCompanions < ActiveRecord::Migration[8.0]
  def change
    create_table :companions do |t|
      t.references :user, null: false, foreign_key: true
      t.references :colleague, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end

