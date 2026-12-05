class CreateStories < ActiveRecord::Migration[8.0]
  def change
    create_table :stories do |t|
      t.integer :event_id, index: true, null: false
      t.string :event_object
      t.string :state
      t.string :title
      t.text :description
      t.string :image_link

      t.timestamps
    end
  end
end
