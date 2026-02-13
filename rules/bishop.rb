require_relative 'piece'

class Bishop < Piece
  TYPE = :bishop

  def movelist(board,pieces,last_moved)
    list = Array.new
    list += diagonal_moves(board)
    list
  end

  def attack_square?(board,target)
    DIAGONAL_DIRECTIONS.each do |f_direction, r_direction|
      file = @location[0] + f_direction
      rank = @location[1] + r_direction

      while within_board?([file,rank])
        return true if target == [file,rank]
        
        break if board[file][rank].is_a?(Piece)
        
        file += f_direction
        rank += r_direction
      end
    end
    false
  end
end