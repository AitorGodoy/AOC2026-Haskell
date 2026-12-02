module AOC.Days.Day02
  ( solve
  ) where
  
-- import Debug.Trace (traceShowId)

solve :: String -> (String, String)
solve input = (show sol1, show sol2)
  where
    sol1 = part1 $ 'r' : init input
    sol2 = part2 $ init input

part1 :: String -> Int
part1 [] = undefined
part1 [_] = 0
part1 (x:y:xs) = distance x y + part1 (y:xs)

part2 :: String -> Int
part2 input = 6 * length input - 5

distance :: Char -> Char -> Int
distance 'r' 'o' = 1
distance 'r' 'g' = 3
distance 'r' 'b' = 4
distance 'r' 'v' = 5
distance 'o' 'g' = 2
distance 'o' 'b' = 3
distance 'o' 'v' = 4
distance 'g' 'b' = 1
distance 'g' 'v' = 2
distance 'b' 'v' = 1
distance x y     = if x == y then 6 else 6 - distance y x
