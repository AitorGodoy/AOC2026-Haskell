module AOC.Days.Day01
  ( solve
  ) where

import qualified Data.Map as Map
-- import Debug.Trace (traceShowId)

type Input = [Int]

solve :: String -> (String, String)
solve inputS = (show sol1, show sol2)
  where
    (sol1, sol2) = part1y2 $ parseInput inputS

part1y2 :: Input -> (Int, Int)
part1y2 input = (sol1, sol2)
  where sol1 = mult3 $ foldr max3 ((0,0),(0,0),(0,0)) countList
        sol2 = mult3 $ foldr min3 ((0,20),(0,20),(0,20)) countList
        countList = Map.assocs $ Map.fromListWith (+) (map (\x -> (x, 1)) input)
        max3 (j, jn) ((x, xn), (y, yn), (z, zn))
          | jn < zn =   ((x, xn), (y, yn), (z, zn))
          | jn < yn =   ((x, xn), (y, yn), (j, jn))
          | jn < xn =   ((x, xn), (j, jn), (y, yn))
          | otherwise = ((j, jn), (x, xn), (y, yn))
        min3 (j, jn) ((x, xn), (y, yn), (z, zn))
          | jn > xn =   ((x, xn), (y, yn), (z, zn))
          | jn > yn =   ((j, jn), (y, yn), (z, zn))
          | jn > zn =   ((y, yn), (j, jn), (z, zn))
          | otherwise = ((y, yn), (z, zn), (j, jn))
        mult3 :: ((Int, Int), (Int, Int), (Int, Int)) -> Int
        mult3 ((x, _), (y, _), (z, _)) = x*y*z


parseInput :: String -> Input
parseInput = map read . lines

