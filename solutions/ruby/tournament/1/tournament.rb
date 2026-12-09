class Team
  attr_reader :name, :wins, :losses, :draws

  def initialize(name)
    @name = name
    @wins = 0
    @losses = 0
    @draws = 0
  end

  def win
    @wins += 1
  end

  def lose
    @losses += 1
  end

  def draw
    @draws += 1
  end

  def played
    @wins + @losses + @draws
  end

  def points
    @wins * 3 + @draws
  end

  def format
    "%-30s | %2d | %2d | %2d | %2d | %2d\n" % [@name, played, @wins, @draws, @losses, points]
  end
end

class Tournament
  def self.tally(input)
    teams = Hash.new {|map, key| map[key] = Team.new(key)}
    input.chomp.each_line do |line|
      team1_name, team2_name, result = line.chomp.split(';')
      team1 = teams[team1_name]
      team2 = teams[team2_name]
      case result
      when 'win'
        team1.win
        team2.lose
      when 'loss'
        team1.lose
        team2.win
      when 'draw'
        team1.draw
        team2.draw
      end
    end
    "%-30s | %2s | %2s | %2s | %2s | %2s\n" % %w[Team MP W D L P] + 
      teams.values.sort_by {|team| [-team.points, team.name]}.map(&:format).join('')
  end
end
