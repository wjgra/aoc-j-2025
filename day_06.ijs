NB. Load and parse input from clipboard
]lines =: <;._2 LF ,~ wd 'clippaste'


nums =: ".>}:lines
ops =: '/'&(,~)"0 ' ' -.~ (>{:lines)

NB. Part 1: Apply the ops to each column
]part_1 =: +/ops 128!:2 "1 |: nums

NB. Part 2

NB. Extract the nums from the columns (TODO: clean this up)
temp =. |:>}:lines
temp2 =: (#temp)($,)".temp NB. Is there a better way to 'flatten' this?
temp2 =: temp2,0
nums2 =:(0 E. temp2) <;._2 temp2
nums2 =: |:>nums2

NB. Applying the operations in the same way as before presents an issue: for sets
NB. containing less than four numbers, zeroes are appended to the array. If the
NB. operation is a '*', then the result is always zero. Note that there are no
NB. 'real' zeroes in the input data.
base_result =: +/ops 128!:2 "1 |: nums2 NB. This excludes * that go to zero

NB. Use the zeroes to identify the results of the missing multiplications
mults =: */&(0&(-.~))"1(|:nums2) NB. For a rank-related reason (TBC), I wasn't able to apply this 'zero removing' op in the above calculation - why?
zeroes =. 0 i. ((<0 1) |: ops 128!:2 nums2)
zeroes =. -. zeroes

]part_2 =: base_result + +/(zeroes # mults)

NB. This was dissatisfying - there must be a better way to remove the zeroes. Possibly using gerunds?