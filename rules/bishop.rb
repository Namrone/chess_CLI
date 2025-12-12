require_relative 'piece'

class Bishop < Piece
  TYPE = :bishop

  def movelist(board,pieces,last_moved)
    list = Array.new
    list += diagonal_moves(board)
    list
  end
end