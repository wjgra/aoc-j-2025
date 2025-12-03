NB. Load and parse input from clipboard
input =. wd 'clippaste'

split =. {{(x E. y,x)<;._2 y,x}}

]intervals =: ".&>'-'split &>',' split input

NB. Part 1: Explicitly generate the invalid IDs in each interval.

NB. Returns the sum of the invalid IDs contained in an interval y=[a,b].
NB. Must be called with rank 1 to ensure we operate on pairs.
sum_invalid =: {{
a =. {.y
b =. {:y

NB. Invalid IDs must be even in length, so find a subinterval [c,d] with even-length endpoints.
len_a =. #":x:a
len_b =. #":x:b

c =. ((0=2|])len_a) { ((10^len_a),a)
d =. ((0=2|])len_b) { ((<:(10^(len_b-1))),b)
len_c =. #":x:c
len_d =. #":x:d

NB. Find the first/last 'half patterns' allowed in the interval.
NB. e.g. for [1234,5678], these are, respectively, 13 (corresponding to 1313) and 56 (corresponding to 5656).
start_c =. ".(-:len_c){.":x:c
end_c =.".(-:len_c)}.":x:c
start_pattern =. >:^:(end_c&>) start_c

start_d =. ".(-:len_d){.":x:d
end_d =. ".(-:len_d)}.":x:d
end_pattern =. <:^:(end_d&<) start_d

NB. Sum the integers in the interval of allowed patterns, then transform to the full pattern.
if. start_pattern <: end_pattern do.
	x:(1+10^(-:len_c)) * (+/(start_pattern }. i. >:end_pattern))
else.
	0
end.
}}

]part_1 =. +/sum_invalid "1 intervals

NB. The above needs cleaning up, particularly around getting the number of digits in each integer. As a quick hack, I used ."x:, but it should be possible to write a verb that uses the usual 'divide by ten until you get zero' approach.

NB. Part 2: Explicitly generate the invalid IDs in each interval, taking care to avoid double-counting.

NB. Gist is to do a sum as per part 1 for each of the different array lengths, subtracting the sums for any lengths which divide the current length.

