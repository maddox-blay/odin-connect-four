#board and game logic for connect four
class Board 
  attr_accessor :board
  def initialize
    @board = [
        ['','','','','','',''],
        ['','','','','','',''],
        ['','','','','','',''],
        ['','','','','','',''],
        ['','','','','','',''],
        ['','','','','','','']
      ]
  end
  
end
