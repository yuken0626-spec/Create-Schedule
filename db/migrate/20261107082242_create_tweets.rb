class CreateTweets < ActiveRecord::Migration[8.1]
  def change
    create_table :tweets do |t|
      t.string :plan
      t.time :time
      t.string :do
      t.string :tag

      t.timestamps
    end
  end
end
