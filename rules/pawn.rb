require_relative 'piece'

class Pawn < Piece
  TYPE = :pawn

  def movable?(board, last_moved)
    @move_list = Array.new

    file = @location[0]
    rank = @location[1]

    forward_move(board, file, rank)

    if @move_count == 0
      two_spaces(board, file, rank)
    end

    capture_moves(board, file, rank)
    enpassant_moves(last_moved)

    @move_count += 1
    return true unless @move_list.empty?
    false
  end
  
  def capture_moves(board, file, rank)
    opposite_color = @color == :wht ? :blk : :wht

    case @color
    when :wht
      rank += 1
    when :blk
      rank -= 1
    end

    file += 1
    @move_list << [file,rank] if board[file][rank].color == opposite_color

    file -= 2
    @move_list << [file,rank] if board[file][rank] == opposite_color
  end
  
  def forward_move(board, file, rank)
    case @color
    when :wht
      rank += 1
    when :blk
      rank -= 1
    end

    return if @pieces.include?(board[file][rank])
    @move_list << [file,rank]
  end

  def two_spaces(board, file, rank)
    case @color
    when :wht
      rank += 2
    when :blk
      rank -= 2
    end

    return if @pieces.include?(board[file][rank])
    @move_list << [file,rank]
  end

  def enpassant_moves(last_moved)
    return if last_moved.move_count > 1 || last_moved.unicode != " \u2659 " || last_moved.unicode != " \u265F "
      
    case @color
    when :wht
      return unless last_moved.location[1] == 4
      rank = 5
    when :blk
      return unless last_moved.location[1] == 3
      rank = 2
    end

    prev_piece_file = last_moved.location[0]
    if prev_piece_file == (@location[0] - 1) || prev_piece_file == (@location[0] + 1)
      @move_list << [prev_piece_file, rank]
    end
  end

end