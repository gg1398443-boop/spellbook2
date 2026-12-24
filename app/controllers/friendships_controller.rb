class FriendshipsController < ApplicationController
  def create
    p "FREIDNSHIP PARAMS", friendship_params[:friend_id]
    friendship = current_user.friendships.build(friend_id: friendship_params[:friend_id])
    p 

    respond_to do |format|
      if friendship.save
        format.html { redirect_to user_path(friendship_params[:friend_id]), notice: "You have 'befriended' this user." }
        format.json { head :no_content, status: :created }
      else
        format.html { redirect_to :back, status: :unprocessable_content }
        format.json { head :no_content }
      end
    end
  end

  def destroy
    @friendship = Friendship.find(params.expect(:id))
    @friendship.destroy!

    respond_to do |format|
      format.html { redirect_to root_path, notice: "You have 'terminated' your relationship.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def friendship_params
    params.expect(friendship: %i[ friend_id user_id ])
  end
end
