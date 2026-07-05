class CreateDocuments < ActiveRecord::Migration[8.1]
  def change
    create_table :documents do |t|
      t.references :pet, null: false, foreign_key: true
      t.string :title
      t.string :category

      t.timestamps
    end
  end
end
