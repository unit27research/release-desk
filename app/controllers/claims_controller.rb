class ClaimsController < ApplicationController
  before_action :set_release_candidate
  before_action :set_claim, only: [ :update, :destroy ]

  def create
    claim = @release_candidate.claims.build(claim_params)

    if claim.save
      redirect_to @release_candidate, notice: "Claim added."
    else
      redirect_to @release_candidate, alert: "Claim could not be saved: #{claim.errors.full_messages.to_sentence}"
    end
  end

  def update
    if @claim.update(claim_params)
      redirect_to @release_candidate, notice: "Claim updated."
    else
      redirect_to @release_candidate, alert: "Claim could not be saved: #{@claim.errors.full_messages.to_sentence}"
    end
  end

  def destroy
    @claim.destroy!
    redirect_to @release_candidate, notice: "Claim removed."
  end

  private

  def set_release_candidate
    @release_candidate = ReleaseCandidate.find(params[:release_candidate_id])
  end

  def set_claim
    @claim = @release_candidate.claims.find(params[:id])
  end

  def claim_params
    params.require(:claim).permit(:text, :supported_scope, :boundary_status, :risk_level)
  end
end
