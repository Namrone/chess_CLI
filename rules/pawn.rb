require_relative 'piece'

class Pawn < Piece
  TYPE = :pawn

  def movable?(board)
    if @move_count == 0
      first_moves(board)
    end

    return true unless @move_list.empty?
    false
  end
  
  def capture_moves(board)
    case @color
    when :wht

    when :blk
    end
  end
  
  def forward_moves(board)
    case @color
    when :wht

    when :blk
    end
  end

  def first_moves(board)
    case @color
    when :wht
      (1..2).each do |n|
        file = @location[0]-n
        rank = @location[1]
        @move_list << [] if board
      end
    when :blk
    end
  end

  def enpassant_movelist(board)
    case @color
    when :wht

    when :blk
    end
  end

  def valid_move(board)
    
  end

end