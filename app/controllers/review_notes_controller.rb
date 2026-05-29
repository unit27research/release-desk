class ReviewNotesController < ApplicationController
  before_action :set_release_candidate
  before_action :set_review_note, only: [ :update, :destroy ]

  def create
    review_note = @release_candidate.review_notes.build(review_note_params)

    if review_note.save
      redirect_to @release_candidate, notice: "Boundary note added."
    else
      redirect_to @release_candidate, alert: "Boundary note could not be saved: #{review_note.errors.full_messages.to_sentence}"
    end
  end

  def update
    if @review_note.update(review_note_params)
      redirect_to @release_candidate, notice: "Boundary note updated."
    else
      redirect_to @release_candidate, alert: "Boundary note could not be saved: #{@review_note.errors.full_messages.to_sentence}"
    end
  end

  def destroy
    @review_note.destroy!
    redirect_to @release_candidate, notice: "Boundary note removed."
  end

  private

  def set_release_candidate
    @release_candidate = ReleaseCandidate.find(params[:release_candidate_id])
  end

  def set_review_note
    @review_note = @release_candidate.review_notes.find(params[:id])
  end

  def review_note_params
    params.require(:review_note).permit(:category, :body)
  end
end
