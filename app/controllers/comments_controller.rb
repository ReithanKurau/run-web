class CommentsController < ApplicationController
  def create
    @chapter = Chapter.find(params[:chapter_id])
    @comment = @chapter.comments.new(comment_params)

    @comment.save
    redirect_to chapter_path(@chapter)
  end

def destroy
  @chapter = Chapter.find(params[:chapter_id])
  @comment = @chapter.comments.find(params[:id])

  @comment.destroy

  redirect_to chapter_path(@chapter)
end

  private

  def comment_params
    params.require(:comment).permit(:content)
  end
end
