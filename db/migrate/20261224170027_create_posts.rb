class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.string :title, null: false
      t.integer :author_id, null: false
      t.references :postable, null: false, polymorphic: true

      t.timestamps
    end
  end
end
