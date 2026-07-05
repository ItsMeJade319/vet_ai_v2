class CreateVaccinations < ActiveRecord::Migration[8.1]
  def change
    create_table :vaccinations do |t|
      t.references :pet, null: false, foreign_key: true
      t.string :brand
      t.string :diseases
      t.date :administered_on

      t.timestamps
    end
  end
end
