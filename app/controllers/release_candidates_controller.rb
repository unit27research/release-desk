class ReleaseCandidatesController < ApplicationController
  before_action :set_release_candidate, only: [ :show, :edit, :update, :destroy ]

  def index
    @release_candidates = ReleaseCandidate
      .includes(:claims, :artifact_manifests, :checklist_items, :review_notes)
      .order(created_at: :desc)
    @primary_release_candidate = @release_candidates.first
  end

  def show
  end

  def new
    @release_candidate = ReleaseCandidate.new(
      status: "reviewing",
      boundary_note: "Local review only; artifacts do not prove broad public claims."
    )
  end

  def create
    @release_candidate = ReleaseCandidate.new(release_candidate_params)

    if @release_candidate.save
      redirect_to @release_candidate, notice: "Release review created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @release_candidate.update(release_candidate_params)
      redirect_to @release_candidate, notice: "Release review updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @release_candidate.destroy!
    redirect_to release_candidates_path, notice: "Release review removed."
  end

  private

  def set_release_candidate
    @release_candidate = ReleaseCandidate
      .includes(:claims, :artifact_manifests, :checklist_items, :review_notes)
      .find(params[:id])
  end

  def release_candidate_params
    params.require(:release_candidate).permit(:title, :summary, :release_scope, :status, :boundary_note)
  end
end
