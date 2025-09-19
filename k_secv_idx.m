function retval = k_secv_idx (distinct_k_sec)
  % return disctionary containing the indices of each elem from distinct_k_sec 
  % HINT: containers.Map
  % Try not to set the key-value pairs iteratively, use containers.Map(keys, values) whenever possible

  n = size(distinct_k_sec)(1);
  for i = 1:n
      ids(i)=i;
  endfor
  retval = containers.Map(distinct_k_sec, ids);

endfunction