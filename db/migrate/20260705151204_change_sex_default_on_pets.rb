class ChangeSexDefaultOnPets < ActiveRecord::Migration[8.1]
  def change
    change_column_default :pets, :sex, from: nil, to: "unknown"
    change_column_null :pets, :sex, false
  end
end
