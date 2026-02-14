class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.string :title
      t.string :description
      t.string :keyword

      t.timestamps
    end
  end
end
