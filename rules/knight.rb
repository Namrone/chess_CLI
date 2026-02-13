require_relative 'piece'

class Knight < Piece
  TYPE = :knight

  def movelist(board,pieces,last_moved)
    list = Array.new
    list += knight_locations(board)
    list
  end

  def attack_square?(board,target)
    moves = [[2,1],[2,-1],[1,2],[-1,2],[-2,1], [-2,-1], [1,-2], [-1,-2]]

    moves.each do |f_direction,r_direction|
      file = @location[0] + f_direction
      rank = @location[1] + r_direction

      return true if target == [file,rank]
    end

    false
  end
end