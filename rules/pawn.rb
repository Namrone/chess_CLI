require_relative 'piece'

class Pawn < Piece
  TYPE = :pawn

  def movelist(board, pieces, last_moved)
    list = Array.new
    file = @location[0]
    rank = @location[1]

    list += forward_move(board, file, rank, 1)

    #if the pawn hasn't moved from original spot then get the 2 tile move
    if @move_count == 0 && list.size == 1
      list += forward_move(board, file, rank, 2)
    end

    list += capture_moves(board, pieces, file, rank)
    list += enpassant_moves(last_moved)

    list
  end
  
  def capture_moves(board, pieces, file, rank)
    opposite_color = @color == :wht ? :blk : :wht
    list = Array.new

    case @color
    when :wht
      rank += 1
    when :blk
      rank -= 1
    end

    files = [file - 1, file + 1]
    files.each do |file|
      next unless within_board?([file,rank]) && pieces.include?(board[file][rank])

      list << [file,rank] if board[file][rank].color == opposite_color      
    end

    list
  end
  
  def forward_move(board, file, rank, spaces)
    case @color
    when :wht
      rank += spaces
    when :blk
      rank -= spaces
    end

    return [] if board[file][rank].is_a?(Piece)
    
    return [[file,rank]]
  end

  def enpassant_moves(last_moved)
    return [] if last_moved == nil || !last_moved.is_a?(Pawn)
    return [] unless last_moved.move_count == 1 && last_moved.location[1] == @location[1] && (last_moved.location[0] - @location[0]).abs == 1
    
    case @color
    when :wht
      return [] unless @location[1] == 4
      rank = 5
    when :blk
      return [] unless @location[1] == 3
      rank = 2
    end

    prev_piece_file = last_moved.location[0]
    if (prev_piece_file - @location[0]).abs == 1
      return [[prev_piece_file, rank]]
    end

    return []
  end

  def attack_square?(board,target)
    ranks = @color == :wht ? 1 : -1
    files = [1,-1]

    files.each do |file|
      attack = [@location[0] + file, @location[1] + ranks]
      next unless self.within_board?(attack)

      return true if attack == target
    end

    false
  end
end