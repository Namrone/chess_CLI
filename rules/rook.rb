require_relative 'piece'

class Rook < Piece
  TYPE = :rook

  def movelist(board, pieces, last_moved)
    list = Array.new
    list += cross_moves(board)
    list
  end

  def attack?(board,target)
    
  end
end