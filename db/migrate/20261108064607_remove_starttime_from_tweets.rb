class RemoveStarttimeFromTweets < ActiveRecord::Migration[8.1]
  def change
    remove_column :tweets, :starttime, :string
  end
end
