class QuestionsController < ApplicationController
  def ask
    # renders view. No data or logic needed.
  end

  def answer
    #  the matching view (answer.html.erb) will be rendered automatically. The instance variables
    #  (@question and @answer) will be available in the view.

    @question = params[:question]

    if @question == "I am going to work"
      @answer = "good."
    elsif @question.end_with?('?')
      @answer = "silly question, go to work!"
    else
      @answer = "Don't care. Go to work!"
    end
  end
end
