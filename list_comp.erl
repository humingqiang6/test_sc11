-module(list_comp).
-export([generate_sequence/0, save_to_random_file/0]).

% Generate a sequence using list comprehension (LC)
generate_sequence() ->
    % Example: Generate squares of numbers from 1 to 10
    [X*X || X <- lists:seq(1, 10)].

% Save the sequence to a file with a random name
save_to_random_file() ->
    Sequence = generate_sequence(),
    RandomSuffix = integer_to_list(rand:uniform(1000000)),
    Filename = "sequence_" ++ RandomSuffix ++ ".txt",
    ok = file:write_file(Filename, io_lib:format("~p~n", [Sequence])),
    io:format("Sequence saved to file: ~s~n", [Filename]),
    {Filename, Sequence}.