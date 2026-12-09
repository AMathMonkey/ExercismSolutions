using System;
using System.Collections.Generic;
using System.Linq;

public class HighScores {
    private List<int> _scores;
    
    public HighScores(List<int> list) {
        _scores = list.ToList(); // Make a copy for safety
    }

    public List<int> Scores() => _scores.ToList(); // Return a copy for safety

    public int Latest() => _scores.Last();

    public int PersonalBest() => _scores.Max();

    public List<int> PersonalTopThree() => _scores.OrderDescending().Take(3).ToList();
}