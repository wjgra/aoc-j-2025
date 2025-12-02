NB. Get sanitised input from clipboard
NB. 'L' has been replaced with '_' and 'R' with ''
] lines =. <@".;._2 LF ,~ wd 'clippaste'

NB. Part 1
part_1 =: +/50= 100 | (+/\>lines)


NB. Part 2
running =.  +/\(50,>lines)

temp =. {{ 
    max =. ({:x) >. ({:y)
    min =. ({:x) <. ({:y)

    hundreds =. (<.(max%100)) - (<.((min-1)%100))

    (({.y)+hundreds), ({:x)
}}/((0&,) "0 running)

part_2 =: {.temp - part_1
