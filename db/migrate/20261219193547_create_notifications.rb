class CreateNotifications < ActiveRecord::Migration[8.1]
  def change
    create_table :notifications do |t|
      t.integer :receiver_id
      t.references :notifiable, null: false, polymorphic: true
      t.boolean :read

      t.timestamps
    end
  end
end
