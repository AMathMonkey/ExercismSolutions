rationalize(successes, trials) = successes .// trials

probabilities(successes, trials) = successes ./ trials 

function checkmean(successes, trials)
    rat_mean = sum(rationalize(successes, trials)) / length(successes)
    float_mean = sum(probabilities(successes, trials)) / length(successes)
    float(rat_mean) == float_mean ? true : rat_mean
end

function checkprob(successes, trials)
    rat_prob = prod(rationalize(successes, trials))
    float_prob = prod(probabilities(successes, trials))
    float(rat_prob) == float_prob ? true : rat_prob
end
