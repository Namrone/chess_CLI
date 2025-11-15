class CLIInterface
  def print_board(board,files)
    rank = 9 

    puts "   ---------------------------------"
    board.each do |row|
      print " #{rank -= 1}"
      print " |"

      printable_row = row.map do |square|
        if square == " \u3000"
          square
        else
          square.unicode
        end
      end

      print printable_row.join("|")
      puts "|\n   ---------------------------------"
    end

    #prints A-H below the board
    puts "   | " + files.join(" | ")
  end

  def origin_request
    print "Please enter the coordinates of the piece you'd like to move. Once you choose a piece there's no changing (touch-move): "
  end

  def destination_request
    print "Please enter the coordinates of where you want to move the piece: "
  end

  def coordinate_error
    print "\nPlease enter a valid coordinate. Starting with Files(A-H) then Ranks(1-8) (ie. C4):"
  end

  def nopiece_error(player)
    puts "The given position doesn't have a #{player} piece at that location"
  end
end