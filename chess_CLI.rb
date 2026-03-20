class CLIInterface
  def print_board(board,files)
    ranks = 7

    puts "   ---------------------------------"
    until ranks < 0 
      printable_row = Array.new

      print " #{ranks+1}"
      print " |"

      for file in 0..7 do
        square = board[file][ranks]
        if square == " \u3000"
          printable_row << square
        else
          printable_row << square.unicode
        end
      end

      print printable_row.join("|")
      puts "|\n   ---------------------------------"

      ranks -= 1
    end

    #prints A-H below the board
    puts "   | " + files.join(" | ")
  end

  def print_player_checked(check, player_color)
    puts "\n~~~~ Type (S)ave anytime to save game ~~~~\n\n"

    color = player_color == :wht ? "White" : "Black"
    case check
    when true
      puts "      ~~~~ #{color} is in check ~~~~"
    when "mated"
      puts "   ~~~~ #{color} has been checkmated ~~~~"
    when "tie"
      puts "      ~~~~ Stalemate ~~~~"
    else
      puts "      ~~~~ It is #{color}'s turn ~~~~"
    end


  end

  def origin_request
    puts "Please enter the coordinates of the piece you'd like to move. Once you choose a piece there's no changing (touch-move): "
  end

  def destination_request
    puts "Please enter the coordinates of where you want to move the piece: "
  end

  def coordinate_error
    puts "\nPlease enter a valid coordinate. Starting with Files(A-H) then Ranks(1-8) (ie. C4):"
  end

  def invalid_move_error
    puts "\nThat was not a valid move for that piece."
  end

  def nopiece_error(player)
    puts "The given position doesn't have a #{player} piece at that location"
  end

  def unmovable_piece
    puts "The chosen piece cannot be moved"
  end

  def pawn_promotion_request
    puts "What piece would you like to promot to? (Q)ueen, (R)ook, (B)ishop, (Kn)ight"
  end

  def invalid_promotion
    puts "Please enter either Q,R,B, or KN"
  end
end