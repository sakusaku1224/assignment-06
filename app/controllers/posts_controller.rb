class PostsController < ApplicationController
  def index
    @posts = Post.all
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(params.require(:post).permit(:title, :start_date, :end_date, :all_day, :memo))
    if @post.save
     flash[:notice] = "スケジュールを保存しました"
     redirect_to posts_path
    else
     render "new", status: :unprocessable_entity
    end
  end

  def show
    @post = Post.find(params[:id])
  end
end
