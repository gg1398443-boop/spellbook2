class CreateRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :requests do |t|
      t.integer :requestor_id

      t.timestamps
    end
  end
end
