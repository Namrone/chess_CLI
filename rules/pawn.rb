require_relative 'piece'

class Pawn < Piece
  TYPE = :pawn

  def movable?(board, pieces, last_moved)
    @move_list = Array.new

    file = @location[0]
    rank = @location[1]

    forward_move(board, pieces, file, rank)

    if @move_count == 0 && @move_list.size == 1
      two_spaces(board, pieces, file, rank)
    end

    capture_moves(board, file, rank)
    enpassant_moves(last_moved)

    @move_count += 1
    return false if @move_list.empty?
    true
  end
  
  def capture_moves(board, file, rank)
    opposite_color = @color == :wht ? :blk : :wht

    case @color
    when :wht
      rank += 1
    when :blk
      rank -= 1
    end

    files = [file - 1, file + 1]
    files.delete_if {|file| file < 0 || file > 7}
    files.each do |file|
      next if board[file][rank] == " \u3000"
      puts "adding at capture_moves"
      @move_list << [file,rank] if board[file][rank].color == opposite_color      
    end
  end
  
  def forward_move(board, pieces, file, rank)
    case @color
    when :wht
      rank += 1
    when :blk
      rank -= 1
    end

    return if pieces.include?(board[file][rank])
    puts "adding at 1st"
    @move_list << [file,rank]
  end

  def two_spaces(board, pieces, file, rank)
    case @color
    when :wht
      rank += 2
    when :blk
      rank -= 2
    end

    return if pieces.include?(board[file][rank])
    puts "adding at 2nd"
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
      puts "adding at passant"
      @move_list << [prev_piece_file, rank]
    end
  end

end