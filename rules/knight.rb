require_relative 'piece'

class Knight < Piece
  TYPE = :knight

  def movelist(board,pieces,last_moved)
    k_moves = [[2,1],[2,-1],[1,2],[-1,2],[-2,1], [-2,-1], [1,-2], [-1,-2]]

    possible_locations(board, k_moves)
  end

  def possible_locations(board, moves)
    moves.each do |direction|
      file = @location[0] + direction[0]
      rank = @location[1] + direction[1]
      
      #skip if the location has a piece that's the same color as the current piece
      next if board[file][rank].is_a?(Piece) && board[file][rank].color == @color
      @move_list << [file,rank]
    end
  end
end