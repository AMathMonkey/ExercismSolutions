package HighScoreBoard;

use v5.38;

our %Scores;

sub set_player_scores (%new_scores) {
    foreach my $name (keys %new_scores) {
        $Scores{$name} = $new_scores{$name}
    }
}

sub get_player_score ($player) {
    $Scores{$player}
}

sub increase_player_scores (%additional_scores) {
    foreach my $name (keys %additional_scores) {
        $Scores{$name} += $additional_scores{$name}
    }
}

sub sort_players_by_name {
    sort keys %Scores
}

sub sort_players_by_score {
    map {$_->[0]} sort {$b->[1] <=> $a->[1]} map {[$_, $Scores{$_}]} keys %Scores
}

sub delete_player ($player) {
    delete $Scores{$player};
}
