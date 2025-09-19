function retval = sample_n_words (text,  widx, kscvidx, k, stoch, word_set, n)
  % Sample word using sample_next_word from the last k elements of text (k-seq), ad it to the end of text
  % repeat n times
  % This function is not tested by the checker, it can be tested as a binus by running `run tema1_script.m`

  newtext = {};

  for i = 1:n
    probs = sample_next_word(text, widx, kscvidx, k, stoch);
    word = prob_choose(probs, word_set);
    text{end+1} = word;
    newtext(i) = word;
  endfor

  retval = newtext;
endfunction
