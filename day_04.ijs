NB. Load and parse input from clipboard
lines =: <;._2 LF ,~ wd 'clippaste'
grid =: '@'&="0 &> lines NB. Guaranteed to be square

NB. Create a set of neighbour masks for each position (this was tricky!)
w =: #grid
b =: w ($!. 0) 1

reshape =: {{(x,#y)$y}}
linemask =: {{(((_1-x) |.!.0 y)+((-x) |.!. 0 y)+((1-x) |.!.0 y))}}
mask =: {{(1-x) |.!.0 (w ($!.0) 3 reshape y linemask b)}}
idx =: ,/(i.w),"0/i.w
coords =: (w,w)$ <"1 idx

masks =: ((*:w),w,w) ($,) {{({.>y) mask ({:>y)}} "0 coords

NB. Part 1: Apply the masks to the grid to identify accessible rolls
temp =. 5>+/"1+/"1(masks*"2 grid)
]part1 =: +/+/((w,w) $ temp) * grid

NB. Part 2: Use the mask to identify the rolls to remove
remove =: {{
temp =. 5>+/"1+/"1(masks*"2 y)
to_remove =. ((w,w) $ temp) * y
y * -.to_remove
}}

end_grid =: remove^:_ grid
]part_2 =: (+/+/grid) - (+/+/end_grid)