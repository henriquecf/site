class AddSourceToPosts < ActiveRecord::Migration[8.1]
  def change
    add_column :posts, :source, :string, null: false, default: "file"
  end
end
