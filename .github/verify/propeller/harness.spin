' Calls the unchanged sample and puts the returned string on P0..P7 (strobe P8, done P9).
OBJ
  sample : "hello"

PUB start | p, c
  dira[9..0]~~
  p := sample.main
  repeat
    c := byte[p++]
    outa[7..0] := c
    outa[8] := 1
    outa[8] := 0
  until c == 0
  outa[9] := 1
  repeat
