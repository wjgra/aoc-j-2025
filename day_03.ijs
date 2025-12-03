NB. Load and parse input from clipboard
lines =: <;._2 LF ,~ wd 'clippaste'
lines =: "."0 &> lines

NB. Part 1 - find the largest digit not at the
NB. end of the list, then the largest digit in
NB. the remaining portion of the list
joltage =. {{
  idx =. (i. >./)}:y
  first =. idx { y
  second=.>./((idx+1)}.y)
  second + first * 10
}}

] part_1 =: +/joltage "1 lines

NB. Part 2 - find the largest digit not in the last 11 digits, then 10...

NB. Here are some building blocks for the solution - we're still missing
NB. a way to pass the start index between rows. It might require reworking.
reshape =. {{(x,#y)$y}}
temp =. {.lines
temp2 =. 12 reshape temp
prefix_len =. {{(<:#y) - i. x}}
c =. 12 prefix_len temp
temp3 =: c {. "_1 temp2
