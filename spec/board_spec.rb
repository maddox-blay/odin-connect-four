require_relative '../lib/board'
describe Board do
  describe '#initialize' do
    context 'when new board object is created' do
      subject(:game_board) {described_class.new}
      it 'creates new board with empty board' do
        expect(subject.board).to eq [
        ['','','','','','',''],
        ['','','','','','',''],
        ['','','','','','',''],
        ['','','','','','',''],
        ['','','','','','',''],
        ['','','','','','','']
      ]
      end
    end
  end
end
