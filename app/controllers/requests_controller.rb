class RequestsController < ApplicationController
  def create
    requests = Request.new(request_params)
    p "REQUEST PARAMS:", request_params
    p "REQUESTS OBJECT:", requests

    respond_to do |format|
      if requests.save
        format.html { redirect_to users_path, notice: "You have sent a 'wierd' letter." }
        format.json { head :no_content, status: :created }
      else
        format.html { redirect_to :back, status: :unprocessable_content }
        format.json { head :no_content }
      end
    end
  end

  def destroy
    @requests = Request.find(params.expect(:id))
    @requests.destroy!

    respond_to do |format|
      format.html { redirect_to root_path, notice: "Whoe, things took a *wierd route* here.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def request_params
    params.expect(request: [ :requestor_id, notification_attributes: [ :receiver_id, :read ] ])
  end
end
