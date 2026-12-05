class RemoveColumnsFromTweets < ActiveRecord::Migration[8.1]
  def change
    remove_column :tweets, :start, :string
    remove_column :tweets, :endtime, :string
  end
end
