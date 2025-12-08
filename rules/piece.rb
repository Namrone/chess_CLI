class Piece
  attr_accessor :unicode, :color, :location, :move_list, :move_count

  PIECE_UNICODES = {
    pawn: {wht: " \u265F ", blk: " \u2659 "},
    rook: {wht: " \u265C ", blk: " \u2656 "},
    knight: {wht: " \u265E ", blk: " \u2658 "},
    bishop: {wht: " \u265D ", blk: " \u2657 "},
    queen: {wht: " \u265B ", blk: " \u2655 "},
    king: {wht: " \u265A ", blk: " \u2654 "}
  }

  def initialize(color, location)
    @color = color
    @location = location
    @unicode = PIECE_UNICODES[self.class::TYPE][color]
    @move_count = 0
    @move_list = Array.new
  end

  def within_board?(array)
    if array[0] >= 0 && array[0] <= 7
      if array[1] >= 0 && array[1] <=7
        return true
      end
    end

    false
  end

  def get_movelist(board,pieces,last_moved)
    @move_list = Array.new
    movelist(board, pieces, last_moved)

    @move_list.delete_if{|array| !within_board?(array)}
    @move_list.uniq!
  end

  def movable?(moves)
    return false if moves.empty?

    true
  end

  def cross_moves(board)
    increment_moves(board, 0, 1)
    increment_moves(board, 0, -1)
    increment_moves(board, 1, 0)
    increment_moves(board, -1, 0)
  end

  def diagonal_moves(board)
    increment_moves(board, 1, 1)
    increment_moves(board, 1, -1)
    increment_moves(board, -1, -1)
    increment_moves(board, -1, 1)
  end

  def perimeter_moves(board)
    file = @location[0]
    rank = @location[1]
    perimeter = [[0, 1],[0, -1],[1, 0],[-1, 0],[1, 1],[1, -1],[-1, -1], [-1, 1]]

    perimeter.each do |arr|
      file += arr[0]
      rank += arr[1]
      next unless within_board?([file,rank])

      if board[file][rank] != " \u3000" 
        next if board[file][rank].color == @color
      end

      @move_list << [file,rank] 
    end
  end

  def increment_moves(board, f_increment, r_increment)
    file = @location[0]
    rank = @location[1]

    loop do
      file += f_increment
      rank += r_increment

      return if !within_board?([file,rank])

      if board[file][rank] == " \u3000" 
        @move_list << [file,rank]        
      else
        @move_list << [file,rank] if board[file][rank].color != @color
        return
      end
    end
  end
end