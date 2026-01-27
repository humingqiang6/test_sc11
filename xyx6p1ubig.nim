# Таблица умножения на Nim

import std/io

proc printMultiplicationTable(n: int) =
  echo "Таблица умножения от 1 до $1:" % [$n]
  echo ""
  
  for i in 1..n:
    var row = ""
    for j in 1..n:
      let result = i * j
      if j == 1:
        row.add($result & " | ")
      else:
        row.add($result & "   ")
    echo row

when isMainModule:
  printMultiplicationTable(9)