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

  DIAGONAL_DIRECTIONS = [[1,1],[1,-1],[-1,1],[-1,-1]]
  CROSS_DIRECTIONS = [[0,1],[0,-1],[-1,0],[1,0]]
  PERIMETER_DIRECTIONS = [[0, 1],[0, -1],[1, 0],[-1, 0],[1, 1],[1, -1],[-1, -1], [-1, 1]]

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

  def get_movelist(board, pieces, king, last_moved)
    list = Array.new
    list += movelist(board, pieces, last_moved)

    list.delete_if{|array| !within_board?(array) unless array.empty?}
    @move_list = list.uniq

    safe_moves(king,board) unless @move_list.empty?
  end

  def movable?(moves)
    return false if moves.empty?

    true
  end

  def cross_moves(board)
    moves = Array.new

    CROSS_DIRECTIONS.each do |f_direction, r_direction|
      moves += increment_moves(board,f_direction,r_direction)
    end

    return moves
  end

  def diagonal_moves(board)
    moves = Array.new

    DIAGONAL_DIRECTIONS.each do |f_direction, r_direction|
      moves += increment_moves(board,f_direction,r_direction)
    end

    return moves
  end

  def perimeter_moves(board)
    moves = Array.new

    PERIMETER_DIRECTIONS.each do |f_direction,r_direction|
      file = @location[0] + f_direction
      rank = @location[1] + r_direction
      next unless within_board?([file,rank])

      if board[file][rank] != " \u3000" 
        next if board[file][rank].color == @color
      end

      moves << [file,rank] 
    end

    return moves
  end

  def increment_moves(board, f_increment, r_increment)
    file = @location[0]
    rank = @location[1]
    moves = Array.new

    loop do
      file += f_increment
      rank += r_increment

      break if !within_board?([file,rank])

      if board[file][rank] == " \u3000" 
        moves << [file,rank]        
      else
        moves << [file,rank] if board[file][rank].color != @color
        return moves
      end
    end

    return moves
  end

  def knight_locations(board)
    moves = [[2,1],[2,-1],[1,2],[-1,2],[-2,1], [-2,-1], [1,-2], [-1,-2]]
    locations = Array.new

    moves.each do |direction|
      file = @location[0] + direction[0]
      rank = @location[1] + direction[1]
      
      #skip if the location has a piece that's the same color as the current piece
      next unless within_board?([file,rank])
      next if board[file][rank].is_a?(Piece) && board[file][rank].color == @color
      locations << [file,rank]
    end

    return locations
  end

  #removes moves that are illegal with a checked king
  def safe_moves(king, board)
    board[@location[0]][@location[1]] = " \u3000" 

    @move_list.delete_if do |move|
      square = board[move[0]][move[1]]
      board[move[0]][move[1]] = self

      king_checklist = king.get_possible_checks(board)
      check = king.in_check?(board,king_checklist)

      board[move[0]][move[1]] = square
      check
    end

    board[@location[0]][@location[1]] = self
  end
end