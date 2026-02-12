require_relative 'piece'

class Knight < Piece
  TYPE = :knight

  def movelist(board,pieces,last_moved)
    list = Array.new
    list += knight_locations(board)
    list
  end

  def attack?(board,target)
    
  end
end