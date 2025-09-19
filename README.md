# Text Generation

## Description
Markov chains are stochastic models that linkes events, with transition probabilities based only on the previous events. They're used in various fields and can be represented as orianted graphs. A text can be seen as a series of events, each event being a word. The method proposes creating a mini-AI based on Markov chains to generate text from an input file. The Markov chain is built using a training set, which involves extracting tokens from the text and defining word sequences. For predictions, the Markov chain is represented as a stochastic matrix, where each element indicates the probability of a word following a given sequence. This allows generating new texts by selecting words based on the previous context.

## Main Library Functions
- `split_input(filePath)`: Tokenizes the input file.
- `punctuation(input)`: Checks if a character is punctuation.
- `distinct_words(tokens)`: Returns sorted and unique tokens.
- `k_secv(A, k)`: Returns k-sequences for a one-dimensional cell array.
- `distinct_k_secv(cell_array)`: Returns sorted and unique k-sequences.
- `word_idx(distinct_wds)`: Returns a dictionary with indices associated with each label.
- `k_secv_idx(distinct_k_sec)`: Returns a dictionary with indices associated with each feature (k-sequence).
- `stochastic_matrix(k_secv_corpus, corpus_words, words_idx, k_secv_idx, k)`: Creates a stochastic matrix.
- `sample_next_word(text, words_idx, k_secv_idx, k, stoch)`: Returns probabilities for the last k-sequence in the text.
- `sample_n_words(text, word_set, kscv_set, k, stoch, word_set, n)`: Generates n words from the given text.

## Usage

1. Open `test_script.m` and select the file that the model should use as its training source.  
2. In `test.txt`, write the text prompt that the model will continue.  

⚠️ **Important:**  
For the algorithm to work correctly, your prompt must end with a sequence of **k consecutive words** that also appear in the training file. This ensures that the `k_secv` function can match the sequence in the stochastic matrix and generate a continuation.
