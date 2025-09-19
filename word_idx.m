function retval = word_idx (distinct_wds)
    % return the word_idx dictionary HINT: containers.Map
    n = size(distinct_wds)(1);
    for i = 1:n
        ids(i)=i;
    endfor
    retval = containers.Map(distinct_wds, ids);

endfunction
