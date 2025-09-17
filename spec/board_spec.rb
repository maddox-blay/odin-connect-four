require_relative '../lib/board'
describe Board do
  describe '#initialize' do
    context 'when new board object is created' do
      subject(:game_board) {described_class.new}
      it 'creates new board with empty board' do
        expect(subject.board).to eq [
        [' ',' ',' ',' ',' ',' ',' '],
        [' ',' ',' ',' ',' ',' ',' '],
        [' ',' ',' ',' ',' ',' ',' '],
        [' ',' ',' ',' ',' ',' ',' '],
        [' ',' ',' ',' ',' ',' ',' '],
        [' ',' ',' ',' ',' ',' ',' ']
      ]
      end
    end
  end

  describe '#drop' do
    context 'when drop is called' do
      subject(:board_test1) {described_class.new}
      it 'drops a token into the lowest unfilled slot and returns row' do
        result = subject.drop('x', 0)
        expect(result).to eq 5
        expect(subject.board[5][0]).to eq 'x'
      end
    end
    context 'when drop is called on a column with some filled slots' do
      subject(:board_test2) {described_class.new}

      before do
        subject.drop('x', 0)
      end
      it 'drops a token into the lowest unfilled slot' do
        result = subject.drop('o', 0)
        expect(result).to eq 4
        expect(subject.board[4][0]).to eq 'o'
      end
    end

    context 'when drop is called on a column with filled slots' do
      subject(:board_test3) {described_class.new}

      before do
        6.times {subject.drop('x', 0)}
      end
      it 'returns false' do
        expect(subject.drop('o', 0)).to be false
        
        subject.drop('o', 0)
        expect(subject.board[0][0]).to eq 'x'
      end
    end
  end

  describe '#full?' do
    context 'when board is full' do
      subject(:board_test4) {described_class.new}

      before do
        6.times {subject.drop('x', 0)}
        6.times {subject.drop('x', 1)}
        6.times {subject.drop('x', 2)}
        6.times {subject.drop('x', 3)}
        6.times {subject.drop('x', 4)}
        6.times {subject.drop('x', 5)}
        6.times {subject.drop('x', 6)}
      end
      it 'returns true' do
        expect(subject).to be_full
      end
    end

    context 'when board is not full' do
      subject(:board_test4) {described_class.new}

      it 'returns false' do
        expect(subject).to_not be_full
      end
    end
  end

  describe '#win?' do
    context 'if four tokens are in a row vertically' do
      subject(:board_test5) {described_class.new}

      before do
        4.times {subject.drop('x', 0)}
      end
      it 'returns true' do
        result = subject.win?('x', 2, 0)
        expect(result).to be true
      end
    end

    context 'if four tokens are in a row horizontally' do
      subject(:board_test5) {described_class.new}

      before do
        subject.drop('x', 0)
        subject.drop('x', 1)
        subject.drop('x', 2)
        subject.drop('x', 3)
      end
      it 'returns true' do
        result = subject.win?('x', 5, 0)
        expect(result).to be true
      end
    end

    context 'if four tokens are in a row diagonally' do
      subject(:board_test5) {described_class.new}

      before do
        subject.board[5][0] = 'x'
        subject.board[4][1] = 'x'
        subject.board[3][2] = 'x'
        subject.board[2][3] = 'x'
      end
      it 'returns true' do
        result = subject.win?('x', 5, 0)
        expect(result).to be true
      end
    end

    #hooooooooot peniiis
    
    context 'if four tokens are in a row anti-diagonally' do
      subject(:board_test5) {described_class.new}

      before do
        subject.board[5][6] = 'x'
        subject.board[4][5] = 'x'
        subject.board[3][4] = 'x'
        subject.board[2][3] = 'x'
      end
      it 'returns true' do
        result = subject.win?('x', 5, 6)
        expect(result).to be true
      end
    end
  end
end
