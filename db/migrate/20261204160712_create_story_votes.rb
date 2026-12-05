class CreateStoryVotes < ActiveRecord::Migration[8.0]
  def change
    create_table :story_votes do |t|
      t.references :story, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.integer :vote_type, default: 0

      t.timestamps
    end

    add_index :story_votes,
              [:story_id, :user_id],
              unique: true
  end
end
