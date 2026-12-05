class RemoveTimeFromTweets < ActiveRecord::Migration[8.1]
  def change
    remove_column :tweets, :time, :string
  end
end
