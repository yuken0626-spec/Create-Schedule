class AddDetailsToTweets < ActiveRecord::Migration[8.1]
  def change
    add_column :tweets, :starttime_one, :time
    add_column :tweets, :starttime_two, :time
    add_column :tweets, :endtime_one, :time
    add_column :tweets, :endtime_two, :time
  end
end
