require_relative 'chess_CLI'

class Chess
  attr_accessor :board

  def initialize
    @cli = CLIInterface.new
    @board = Array.new(8){Array.new(["\u3000"," \u3000"," \u3000"," \u3000"," \u3000"," \u3000"," \u3000"," \u3000"," \u3000"," \u3000"])}
    @files = ("A".."H").to_a
    @white_pieces = {" \u265C " => [[7,0],[7,7]], " \u265E " => [[7,1],[7,6]], " \u265D " => [[7,2],[7,5]], " \u265B " => [[7,3]], " \u265A " => [[7,4]]," \u265F " => [[6,0],[6,1],[6,2],[6,3],[6,4],[6,5],[6,6],[6,7]]}
    @black_pieces = {" \u2656 " => [[0,0],[0,7]], " \u2658 " => [[0,1],[0,6]], " \u2657 " => [[0,2],[0,5]], " \u2655 " => [[0,3]], " \u2654 " => [[0,4]]," \u2659 " => [[1,0],[1,1],[1,2],[1,3],[1,4],[1,5],[1,6],[1,7]]}
    @current_move = Array.new(2)
    @current_player = "Wht"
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
      break if valid_piece?(move_from)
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

  def valid_piece?(cords)
    case @current_player
    when 'Wht'
      @white_pieces.each_pair do |key,value|
        return key if value.include?(cords)
      end
    when 'Blk'
      @black_pieces.each_pair do |key, value|
        return key if value.include?(cords) 
      end
    end
    
    @cli.nopiece_error(@current_player)
    false
  end


end