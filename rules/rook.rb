require_relative 'piece'

class Rook < Piece
  TYPE = :rook

  def movelist(board, pieces, last_moved)
    increment_moves(board, 0, 1)
    increment_moves(board, 0, -1)
    increment_moves(board, 1, 0)
    increment_moves(board, -1, 0)
  end
end