require_relative 'piece'

class Queen < Piece
  TYPE = :queen

  def movelist(board, pieces, last_moved)
    cross_moves(board)
    diagonal_moves(board)
    perimeter_moves(board)
  end
end