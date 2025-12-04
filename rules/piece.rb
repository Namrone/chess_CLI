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

  def movable?(board, pieces, last_moved)
    movelist(board, pieces, last_moved)

    @move_list.delete_if{|array| !within_board?(array)}
    return false if @move_list.empty?

    @move_count += 1
    true
  end
end