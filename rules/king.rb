require_relative 'piece'

class King < Piece
  TYPE = :king

  def movelist(board, pieces, last_moved)
    perimeter_moves(board)
    
    if @move_count == 0
      castle_moves(board,pieces)
    end
  end

  def castle_moves(board,pieces)
    queenside_files = [1,2,3]
    kingside_files = [5,6]

    rank = @color == :wht ? 0 : 7

    if board[0][rank].is_a?(Rook) && board[0][rank].move_count == 0
      @move_list << [2,rank] if empty_spaces?(board, queenside_files,rank)
    end

    if board[7][rank].is_a?(Rook) && board[7][rank].move_count == 0
      @move_list << [6,rank] if empty_spaces?(board, kingside_files, rank)
    end
  end

  def empty_spaces?(board, files,rank)
    files.each do |file|
      return false if board[file][rank].is_a?(Piece)
    end

    true
  end
end