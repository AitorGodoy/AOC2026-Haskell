module AOC.Registry
  ( lookupDay
  ) where

import AOC.Day (Day)
import qualified AOC.Days.Day01 as Day01
import qualified AOC.Days.Day02 as Day02
import qualified AOC.Days.Day03 as Day03
import qualified AOC.Days.Day04 as Day04
import qualified AOC.Days.Day05 as Day05
import qualified AOC.Days.Day06 as Day06
import qualified AOC.Days.Day07 as Day07
import qualified AOC.Days.Day08 as Day08
import qualified AOC.Days.Day09 as Day09
import qualified AOC.Days.Day10 as Day10
import qualified AOC.Days.Day11 as Day11
import qualified AOC.Days.Day12 as Day12

lookupDay :: Int -> Maybe Day
lookupDay dayNumber = lookup dayNumber days
  where
    days =
      [ (1, Day01.solve)
      , (2, Day02.solve)
      , (3, Day03.solve)
      , (4, Day04.solve)
      , (5, Day05.solve)
      , (6, Day06.solve)
      , (7, Day07.solve)
      , (8, Day08.solve)
      , (9, Day09.solve)
      , (10, Day10.solve)
      , (11, Day11.solve)
      , (12, Day12.solve)
      ]
