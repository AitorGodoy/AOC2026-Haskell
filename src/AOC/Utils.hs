module AOC.Utils (
    pairs
) where

pairs :: [a] -> [(a, a)]
pairs [] = undefined
pairs [_] = []
pairs (x:xs) = [(x, y) | y <- xs] ++ pairs xs