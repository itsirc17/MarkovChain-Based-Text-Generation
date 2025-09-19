function B = k_secv (A, k)
  % given an array [a b a b c] and k=2
  % should return [ab ba ab bc]
  % HINT: use strjoin 

  B = {};

  for i = 1:(size(A)(1) - k)
    B{end+1} = strjoin(A(i:i + k - 1));
  endfor

  B = B';

endfunction
