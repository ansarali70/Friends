class RemoveFriendFromCompanions < ActiveRecord::Migration[8.0]
  def change
    remove_reference :companions, :friend, null: false, foreign_key: true
  end
end
