require_relative 'chess_CLI'
require_relative "rules/pawn"
require_relative "rules/rook"
require_relative "rules/knight"
require_relative "rules/bishop"
require_relative "rules/queen"
require_relative "rules/king"

class Chess
  attr_accessor :board, :pieces

  def initialize
    @cli = CLIInterface.new
    @board = Array.new(8) {Array.new(8, " \u3000")}
    @files = ("A".."H").to_a
    @current_move = Array.new(2)
    @current_player = :wht
    @last_moved = nil

    @pieces = []
    @pieces += [[0,0],[7,0]].map {|pos| Rook.new(:wht, pos)}
    @pieces += [[1,0],[6,0]].map {|pos| Knight.new(:wht,pos)}
    @pieces += [[2,0],[5,0]].map {|pos| Bishop.new(:wht,pos)}
    @pieces << Queen.new(:wht,[3,0])
    @white_king = King.new(:wht,[4,0])
    @pieces << @white_king
    @pieces += (0..7).map {|pos| Pawn.new(:wht,[pos,1])}

    @pieces += [[0,7],[7,7]].map {|pos| Rook.new(:blk, pos)}
    @pieces += [[1,7],[6,7]].map {|pos| Knight.new(:blk,pos)}
    @pieces += [[2,7],[5,7]].map {|pos| Bishop.new(:blk,pos)}
    @pieces << Queen.new(:blk,[3,7])
    @black_king = King.new(:blk,[4,7])
    @pieces << @black_king
    @pieces += (0..7).map {|pos| Pawn.new(:blk,[pos,6])}
  end

  def display_board
    overlay_pieces
    @cli.print_board(@board,@files)
  end

  def overlay_pieces
    @pieces.each do |piece|
      @board[piece.location[0]][piece.location[1]] = piece
    end
  end

  def get_player_piece
    piece = nil

    loop do
      @cli.origin_request
      move_from = get_player_move
      move_from = convert_coordinates(move_from)
      piece = chosen_piece?(move_from)

      next if piece == false
      #Continues if player chose one of their movable pieces
      break if piece.movable?(@board, @pieces, @last_moved)
    end
  end

  def get_move_location(piece)
    move_to = nil

    loop do
      @cli.destination_request
      move_to = get_player_move
      move_to = convert_coordinates(move_to)

      break if piece.movelist.include?(move_to)
    end

    return move_to
  end

  def get_player_move
    loop do 
      move = gets.chomp
      return move if valid_coordinates?(move)

      @cli.coordinate_error
    end
  end

  #tests if player entry is within the range of the board
  def valid_coordinates?(cords)
    return true if cords.length == 2 && @files.include?(cords[0].capitalize) && (cords[1].to_i >= 1 && cords[1].to_i <= 8)

    false
  end

  def convert_coordinates(cords)
    pos = Array.new(2)

    pos[0] = @files.index(cords[0].capitalize)
    pos[1] = cords[1].to_i - 1
    
    pos
  end

  #Returns the piece the player chose to move otherwise returns false
  def chosen_piece?(cords)
    @pieces.each do |piece|
      return piece if piece.color == @current_player && piece.location == cords
    end
    
    @cli.nopiece_error(@current_player)
    false
  end

  #removes moves that are illegal with a checked king
  def safe_moves(piece)
    piece_file = piece.location[0]
    piece_rank = piece.location[1]
    @board[piece_file][piece_rank] = " \u3000" 

    king_square = @current_player == :wht ? @white_king.location : @black_king.location

    piece.move_list.delete_if do |move|
      square = @board[move[0]][move[1]]
      @board[move[0]][move[1]] = piece

      check = in_check?(@board, king_square)

      @board[move[0]][move[1]] = square
      check
    end

    @board[piece_file][piece_rank] = piece
  end

  def in_check?(temp_board, square)
    @pieces.each do |piece|
      next if piece.color == @current_player

      return true if piece.attack_square(temp_board, square)
    end

    false
  end

  def checkmate?
    @pieces.each do |piece|
      return false if piece.color == @color && !piece.move_list.empty?
    end

    true
  end
end