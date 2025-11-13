require_relative 'chess_CLI'
require_relative "rules/pawn"
require_relative "rules/rook"
require_relative "rules/knight"
require_relative "rules/bishop"
require_relative "rules/queen"
require_relative "rules/king"

class Chess
  attr_accessor :board

  def initialize
    @cli = CLIInterface.new
    @board = Array.new(8){Array.new(["\u3000"," \u3000"," \u3000"," \u3000"," \u3000"," \u3000"," \u3000"," \u3000"," \u3000"," \u3000"])}
    @files = ("A".."H").to_a
    @current_move = Array.new(2)
    @current_player = "Wht"
    
    @pieces = []
    @pieces += [[7,7],[7,0]].map {|pos| Rook.new(:wht, pos)}
    @pieces += [[7,1],[7,6]].map {|pos| Knight.new(:wht,pos)}
    @pieces += [[7,2],[7,5]].map {|pos| Bishop.new(:wht,pos)}
    @pieces << Queen.new(:wht,[[7,3]])
    @pieces << King.new(:wht,[[7,4]])
    @pieces += (0..7).map {|pos| Pawn.new(:wht,[6,pos])}

    @pieces += [[0,0],[0,7]].map {|pos| Rook.new(:blk, pos)}
    @pieces += [[0,1],[0,6]].map {|pos| Knight.new(:blk,pos)}
    @pieces += [[0,2],[0,5]].map {|pos| Bishop.new(:blk,pos)}
    @pieces << Queen.new(:blk,[0,3])
    @pieces << King.new(:blk,[0,4])
    @pieces += (0..7).map {|pos| Pawn.new(:blk,[1,pos])}
  end

  def board
    overlay_pieces
    @cli.print_board(@board,@files)
  end

  def overlay_pieces
    @black_pieces.each_key do |piece|
      unless @black_pieces[piece].empty?
        @black_pieces[piece].each {|cord| @board[cord[0]][cord[1]+1] = piece}
      end
    end

    @white_pieces.each_key do |piece|
      unless @white_pieces[piece].empty?
        @white_pieces[piece].each {|cord| @board[cord[0]][cord[1]+1] = piece}
      end
    end
  end

  def move_sequence
    loop do
      @cli.origin_request
      move_from = get_player_move
      move_from = convert_coordinates(move_from)
      piece = chosen_piece?(move_from)

      #breaks loop if player chose one of their pieces
      break if piece
    end

    loop do
      @cli.destination_request
      move_to = get_player_move
      move_to = convert_coordinates(move_to)
      break if valid_move?(move_to)
    end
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

    pos[1] = @files.index(cords[0].capitalize)
    pos[0] = 8 - cords[1].to_i
    
    pos
  end

  #Returns the piece the player chose to move otherwise returns false
  def chosen_piece?(cords)
    case @current_player
    when 'Wht'
      @white_pieces.each_pair do |piece,piece_positions|
        return piece if piece_positions.include?(cords)
      end
    when 'Blk'
      @black_pieces.each_pair do |piece,piece_positions|
        return piece if piece_positions.include?(cords) 
      end
    end
    
    @cli.nopiece_error(@current_player)
    false
  end


end