require_relative 'piece'

class Queen < Piece
  TYPE = :queen

  def movelist(board, pieces, last_moved)
    list = Array.new
    
    list += cross_moves(board)
    list += diagonal_moves(board)
    list += perimeter_moves(board)

    list
  end

  def attack?(board,target)
    
  end
end