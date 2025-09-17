require_relative 'board'
#player and player logic for connect four
class Player 
  def initialize(_token, _board = nil)
    @token = _token
    @board = _board
  end

  def drop(_column)
    @board.drop(@token, _column)
  end

  def win?(_row, _column)
    @board.win?(@token, _row, _column)
  end
end
