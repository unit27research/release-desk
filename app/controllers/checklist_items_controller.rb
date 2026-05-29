class ChecklistItemsController < ApplicationController
  before_action :set_release_candidate
  before_action :set_checklist_item, only: [ :update, :destroy ]

  def create
    checklist_item = @release_candidate.checklist_items.build(checklist_item_params.merge(position: next_position))

    if checklist_item.save
      redirect_to @release_candidate, notice: "Release gate added."
    else
      redirect_to @release_candidate, alert: "Release gate could not be saved: #{checklist_item.errors.full_messages.to_sentence}"
    end
  end

  def update
    if @checklist_item.update(checklist_item_params)
      redirect_to @release_candidate, notice: "Release gate updated."
    else
      redirect_to @release_candidate, alert: "Release gate could not be saved: #{@checklist_item.errors.full_messages.to_sentence}"
    end
  end

  def destroy
    @checklist_item.destroy!
    redirect_to @release_candidate, notice: "Release gate removed."
  end

  private

  def set_release_candidate
    @release_candidate = ReleaseCandidate.find(params[:release_candidate_id])
  end

  def set_checklist_item
    @checklist_item = @release_candidate.checklist_items.find(params[:id])
  end

  def checklist_item_params
    params.require(:checklist_item).permit(:label, :status, :required)
  end

  def next_position
    @release_candidate.checklist_items.maximum(:position).to_i + 1
  end
end
