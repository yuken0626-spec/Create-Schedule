class TweetsController < ApplicationController
 before_action :authenticate_user!, except: [:top]
 before_action :set_calendar_shares, only: [:myp]
 def top
 end


 def new
    @tweet = Tweet.new(start_time: params[:start_time])
 end

 def share
    @tweets = Tweet.all 
 end

 def myp
  @tweets = current_user.tweets
  @tags = current_user.tweets.pluck(:tag).uniq.compact

  if params[:tag].present?
    @tweets = @tweets.where(tag: params[:tag])
  elsif params[:search].present?
    @tweets = @tweets.where(
      "tweets.plan LIKE ? OR tweets.do LIKE ? OR tweets.tag LIKE ?",
      "%#{params[:search]}%",
      "%#{params[:search]}%",
      "%#{params[:search]}%"
    )
  end

  @calendar_tweets = @tweets.where.not(start_time: nil)
end



def create
    @tweet = Tweet.new(tweet_params)

    @tweet.user_id = current_user.id
    
    if @tweet.save
      redirect_to :action => "myp"
    else
      redirect_to :action => "new"
    
    end
  
  end

  
# 投稿詳細
  def show
    @tweet = Tweet.find(params[:id])
  end

  # 編集フォーム
  def edit
    @tweet = Tweet.find(params[:id])
  end

  # 投稿の更新
 def update
    tweet = Tweet.find(params[:id])
    if tweet.update(tweet_params)
      redirect_to :action => "show", :id => tweet.id
    else
      redirect_to :action => "new"
    end
  end

  # 投稿の削除
  def destroy
    tweet = Tweet.find(params[:id])
    tweet.destroy
    redirect_to action: :myp
  end

 def hozon
  if params[:date].present?
    target_date = params[:date].to_date
    @tweets = current_user.tweets.where(start_time: target_date.all_day)
  else
    @tweets = []
  end

 

 end



  private

  def tweet_params
    params.require(:tweet).permit(:plan, :starttime_one, :endtime_one, :do, :tag, :start_time)   
 end

 def set_calendar_shares
    @calendar_shares_given = current_user.calendar_shares_given.includes(:shared_with)
    @calendar_owners = current_user.calendar_owners
  end 
end