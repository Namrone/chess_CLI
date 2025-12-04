require_relative 'piece'

class Pawn < Piece
  TYPE = :pawn

  def movable?(board, pieces, last_moved)
    @move_list = Array.new

    file = @location[0]
    rank = @location[1]

    forward_move(board, pieces, file, rank, 1)

    if @move_count == 0 && @move_list.size == 1
      forward_move(board, pieces, file, rank, 2)
    end

    capture_moves(board, pieces, file, rank)
    enpassant_moves(last_moved)

    @move_list.delete_if{|array| !within_board?(array)}
    return false if @move_list.empty?

    @move_count += 1
    true
  end
  
  def capture_moves(board, pieces, file, rank)
    opposite_color = @color == :wht ? :blk : :wht

    case @color
    when :wht
      rank += 1
    when :blk
      rank -= 1
    end

    files = [file - 1, file + 1]
    files.each do |file|
      next unless pieces.include?(board[file][rank])

      @move_list << [file,rank] if board[file][rank].color == opposite_color      
    end
  end
  
  def forward_move(board, pieces, file, rank, spaces)
    case @color
    when :wht
      rank += spaces
    when :blk
      rank -= spaces
    end

    return if pieces.include?(board[file][rank])
    @move_list << [file,rank]
  end

  def enpassant_moves(last_moved)
    return if last_moved == nil
    return unless last_moved.move_count == 1 || last_moved.unicode == " \u2659 " || last_moved.unicode == " \u265F "
      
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