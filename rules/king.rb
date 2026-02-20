require_relative 'piece'

class King < Piece
  TYPE = :king

  def movelist(board, pieces, last_moved)
    list = Array.new
    list += perimeter_moves(board)
    
    if @move_count == 0
      list += castle_moves(board,pieces)
    end
 
    list
  end

  def castle_moves(board,pieces)
    return [] if @move_count > 0

    list = Array.new
    queenside_files = [1,2,3]
    kingside_files = [5,6]

    rank = @color == :wht ? 0 : 7

    #Finds if both corners are rooks and haven't moved
    if board[0][rank].is_a?(Rook) && board[0][rank].move_count == 0
      list << [2,rank] if empty_spaces?(board, queenside_files,rank)
    end

    if board[7][rank].is_a?(Rook) && board[7][rank].move_count == 0
      list << [6,rank] if empty_spaces?(board, kingside_files, rank)
    end
 
    list
  end

  def empty_spaces?(board, files,rank)
    files.each do |file|
      return false if board[file][rank].is_a?(Piece)
    end

    true
  end

  def attack_square?(board,target)
    PERIMETER_DIRECTIONS.each do |f_direction,r_direction|
      file = @locaiton[0] + f_direction
      rank = @location[1] + r_direction

      return true if target == [file,rank]
    end

    false
  end
end