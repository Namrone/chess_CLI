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
    @fifty_moves_rule = 0
    @player_checked = false

    #Initialize white pieces
    @pieces = []
    @pieces += [[0,0],[7,0]].map {|pos| Rook.new(:wht, pos)}
    @pieces += [[1,0],[6,0]].map {|pos| Knight.new(:wht,pos)}
    @pieces += [[2,0],[5,0]].map {|pos| Bishop.new(:wht,pos)}
    @pieces << Queen.new(:wht,[3,0])
    @white_king = King.new(:wht,[4,0])
    @pieces << @white_king
    @pieces += (0..7).map {|pos| Pawn.new(:wht,[pos,1])}

    #Initialize black pieces
    @pieces += [[0,7],[7,7]].map {|pos| Rook.new(:blk, pos)}
    @pieces += [[1,7],[6,7]].map {|pos| Knight.new(:blk,pos)}
    @pieces += [[2,7],[5,7]].map {|pos| Bishop.new(:blk,pos)}
    @pieces << Queen.new(:blk,[3,7])
    @black_king = King.new(:blk,[4,7])
    @pieces << @black_king
    @pieces += (0..7).map {|pos| Pawn.new(:blk,[pos,6])}

    overlay_pieces
  end

  def display_board
    @cli.print_player_checked(@player_checked, @current_player)
    @cli.print_board(@board,@files)
  end

  def overlay_pieces
    @pieces.each do |piece|
      @board[piece.location[0]][piece.location[1]] = piece
    end
  end

  def get_pieces_movelist
    @pieces.each do |piece|
      next unless piece.color == @current_player
      
      piece.get_movelist(@board,@pieces,@last_moved)
    end
    
    @pieces.each do |piece| 
      next if piece.move_list == nil || piece.move_list.empty?
      
      safe_moves(piece) unless piece.move_list == nil || piece.move_list.empty?
    end
  end

  #Sequence to get a movable piece
  def get_player_piece
    @cli.origin_request
    piece = nil
    
    loop do
      move_from = player_input

      if valid_coordinates?(move_from)
        move_from = convert_coordinates(move_from)
        piece = board[move_from[0]][move_from[1]]

        if !piece.is_a?(Piece) || piece.color != @current_player
          @cli.nopiece_error(@current_player)
        elsif piece.move_list.empty?
          @cli.unmovable_piece
        else
          break
        end

      else
        @cli.coordinate_error
      end
    end

    piece
  end

  def get_move_location(piece)
    cords = nil

    loop do
      @cli.destination_request
      move_to = player_input

      if valid_coordinates?(move_to)
        cords = convert_coordinates(move_to)
        return cords if piece.move_list.include?(cords)
        @cli.invalid_move_error
      else
        @cli.coordinate_error
      end
    end
  end

  def player_input
    move = gets.chomp
    
    move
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

  # #Returns the piece the player chose to move otherwise returns false
  # def chosen_piece?(cords)
  #   unless valid_coordinates?(cords)
  #     @cli.nopiece_error(@current_player)
  #     return false
  #   end

  #   file = cords[0]
  #   rank = cords[1]
  #   piece = @board[file][rank]

  #   return piece if piece.is_a?(Piece)
  # end

  #removes moves that are illegal with a checked king
  def safe_moves(piece)
    piece_file = piece.location[0]
    piece_rank = piece.location[1]
    @board[piece_file][piece_rank] = " \u3000" 

    king_square = @current_player == :wht ? @white_king.location : @black_king.location

    piece.move_list.delete_if do |move|
      removed_piece = @board[move[0]][move[1]]
      @pieces.delete(removed_piece) if removed_piece.is_a?(Piece)

      @board[move[0]][move[1]] = piece

      king_square = move if piece.is_a?(King)

      check = in_check?(@board, king_square)
      @player_checked = true if check

      @board[move[0]][move[1]] = removed_piece
      @pieces << removed_piece if removed_piece.is_a?(Piece)
      
      check
    end

    @board[piece_file][piece_rank] = piece
  end

  #Moves the piece on the board and removes enemy piece if affected
  def move_piece(piece, move_to)
    @board[piece.location[0]][piece.location[1]] = " \u3000" 
    
    file = move_to[0]
    rank = move_to[1]

    if @board[file][rank].is_a?(Piece)
      @pieces.delete(@board[file][rank])
    end

    #Pawn promotion
    if piece.is_a?(Pawn) && rank == 0 || rank == 7
      piece = pawn_promotion(piece,[file,rank])
    else
      piece.location = move_to
    end
    
    @board[file][rank] = piece
    piece.move_count += 1
  end

  def fifty_moves_reset(piece, move_to)
    if piece.is_a?(Pawn) || board[move_to[0]][move_to[1]].is_a?(Piece)
      @fifty_moves_rule = 0
    else
      @fifty_moves_rule += 1
    end
  end

  #checks if king is in check
  def in_check?(temp_board, king_square)
    @pieces.each do |piece|
      next if piece.color == @current_player

      return true if piece.attack_square?(temp_board, king_square)
    end

    false
  end

  def checkmate?
    current_pieces = []
    opponent_pieces = []

    @pieces.each do |piece|
      if piece.color == @current_player
        current_pieces << piece
      else
        opponent_pieces << piece
      end
    end

    #Returns false if the player has a piece that can still move
    current_pieces.each{|piece| return false unless piece.move_list.empty?}
    
    #Returns true if the player's king is under attack w/ no movable piece
    if @player_checked
      @cli.checkmated(@current_player)
      return true
    end

    false
  end

  #tests for stalemates and draws
  def stalemate?
    opponent_king = @current_player == :wht ? @black_king : @white_king

    return true if no_king_moves_stalemate?(opponent_king)
    return true if fifty_move_draw?
    
    false
  end

  def no_king_moves_stalemate?(king)
    @pieces.each do |piece|
        return false if piece.color == @current_player && !piece.move_list.empty?
    end
    
    true
  end

  def fifty_move_draw?
    return true if @fifty_moves_rule >= 50

    false
  end

  def change_player
    @current_player = @current_player == :wht ? :blk : :wht
    @player_checked = false
  end

  def pawn_promotion(piece, cords)
    @cli.pawn_promotion_request
    @pieces.delete(piece)
    replacement = nil

    loop do
      promo = gets.chomp.upcase

      case promo
      when "Q", "QUEEN"
        replacement = Queen.new((piece.color),cords)
      when "R", "ROOK"
        replacement = Rook.new((piece.color),cords)
      when "B", "BISHOP"
        replacement = Bishop.new((piece.color),cords)
      when "KN", "KNIGHT"
        replacement = Knight.new((piece.color),cords)
      else
        @cli.invalid_promotion
        next
      end

      replacement.move_count = piece.move_count
      break
    end

    @pieces << replacement
    return replacement
  end
end