class ArtifactManifestsController < ApplicationController
  before_action :set_release_candidate
  before_action :set_artifact_manifest, only: [ :update, :destroy ]

  def create
    artifact_manifest = @release_candidate.artifact_manifests.build(artifact_manifest_params)

    if artifact_manifest.save
      redirect_to @release_candidate, notice: "Supporting artifact added."
    else
      redirect_to @release_candidate, alert: "Supporting artifact could not be saved: #{artifact_manifest.errors.full_messages.to_sentence}"
    end
  end

  def update
    if @artifact_manifest.update(artifact_manifest_params)
      redirect_to @release_candidate, notice: "Supporting artifact updated."
    else
      redirect_to @release_candidate, alert: "Supporting artifact could not be saved: #{@artifact_manifest.errors.full_messages.to_sentence}"
    end
  end

  def destroy
    @artifact_manifest.destroy!
    redirect_to @release_candidate, notice: "Supporting artifact removed."
  end

  private

  def set_release_candidate
    @release_candidate = ReleaseCandidate.find(params[:release_candidate_id])
  end

  def set_artifact_manifest
    @artifact_manifest = @release_candidate.artifact_manifests.find(params[:id])
  end

  def artifact_manifest_params
    params.require(:artifact_manifest).permit(:name, :manifest_path, :artifact_count, :hash_summary, :limitations)
  end
end
