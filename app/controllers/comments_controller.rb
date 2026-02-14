class CommentsController < ApplicationController
  before_action :set_idea

  def create
    @comment = @idea.comments.build(comment_params)

    if @comment.save
      redirect_to @idea, notice: "Comment was successfully created."
    else
      redirect_to @idea, alert: "Comment could not be saved."
    end
  end

  def destroy
    @comment = @idea.comments.find(params.expect(:id))
    @comment.destroy!

    redirect_to @idea, notice: "Comment was successfully deleted.", status: :see_other
  end

  private

  def set_idea
    @idea = Idea.find(params.expect(:idea_id))
  end

  def comment_params
    params.expect(comment: [:user_name, :body])
  end
end
