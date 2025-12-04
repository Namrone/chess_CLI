require_relative 'piece'

class Rook < Piece
  TYPE = :rook

  def movelist(board, pieces, last_moved)
    cross_moves(board)
  end
end