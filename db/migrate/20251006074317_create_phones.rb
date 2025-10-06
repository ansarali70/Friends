class CreatePhones < ActiveRecord::Migration[8.0]
  def change
    create_table :phones do |t|
      t.string :number
      t.references :phoneable, polymorphic: true, null: false

      t.timestamps
    end
  end
end
