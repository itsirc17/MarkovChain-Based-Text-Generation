function probs = sample_next_word (text, words_idx, k_secv_idx, k, stoch)
  % return scaled or unscaled probabilities (line of the stochastic matrix) corresponding to the last k-squence of text

  [n, ~] = size(text)(1);
  [m, ~] = size(words_idx);
  probs = zeros(1, m);

  word = strjoin(text(n - k + 1:n));

  probs(:) = stoch(k_secv_idx(word), :);

endfunction
