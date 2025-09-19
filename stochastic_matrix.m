function retval = stochastic_matrix(k_secv_corpus, corpus_words, words_set, k_secv_set, k)
    % build the stochastic matrix. Bonus if it is sparse
    % The 'stochastic' matrix SHOULD NOT be scaled (divided by sum of all)
    % It should just be entry-wise
    % This is how the checker tests it, to not have to deal with floating point errors
    
    words_index = word_idx(words_set);
    secv_index = k_secv_idx(k_secv_set);
    [n, ~] = size(k_secv_corpus)(1);
    retval = zeros(size(secv_index), size(words_index));
    for i = 1:n
        retval( secv_index(k_secv_corpus{i}), words_index(corpus_words{i + k}) )++;
    endfor
    retval = sparse(retval);
end
