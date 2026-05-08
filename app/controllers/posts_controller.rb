class PostsController < ApplicationController
  before_action :set_post, only: [ :show, :edit, :update, :destroy ]
  def index
    @posts = Post.all
    @today = Date.today
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)
    if @post.save
      flash[:notice] = "スケジュールを保存しました"
      redirect_to posts_path
    else
      flash.now[:alert] = "スケジュールの登録に失敗しました"
      render "new", status: :unprocessable_entity
    end
  end

  def show
  end

  def edit
  end

  def update
    if @post.update(post_params)
      flash[:notice] = "スケジュールを更新しました"
      redirect_to posts_path
    else
      flash.now[:alert] = "スケジュールの更新に失敗しました"
      render "edit", status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    flash[:notice] = "スケジュールを削除しました"
    redirect_to posts_path
  end

  private
  def set_post
    @post = Post.find(params[:id])
  end
  def post_params
    params.require(:post).permit(
      :title,
      :start_date,
      :end_date,
      :all_day,
      :memo)
  end
end
