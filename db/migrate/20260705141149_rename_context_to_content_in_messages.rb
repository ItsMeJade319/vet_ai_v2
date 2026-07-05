class RenameContextToContentInMessages < ActiveRecord::Migration[8.1]
  def change
    rename_column :messages, :context, :content
  end
end
