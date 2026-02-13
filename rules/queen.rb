require_relative 'piece'

class Queen < Piece
  TYPE = :queen

  def movelist(board, pieces, last_moved)
    list = Array.new
    
    list += cross_moves(board)
    list += diagonal_moves(board)

    list
  end

  def attack_square?(board,target)
    queen_directions = DIAGONAL_DIRECTIONS + CROSS_DIRECTIONS
    
    queen_directions.each do |f_direction,r_direction|
      file = location[0] + f_direction
      rank = location[1] + r_direction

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