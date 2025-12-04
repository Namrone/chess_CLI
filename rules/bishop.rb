require_relative 'piece'

class Bishop < Piece
  TYPE = :bishop

  def movelist(board,pieces,last_moved)
    diagonal_moves(board)
  end
end