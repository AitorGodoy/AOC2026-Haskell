{-# LANGUAGE OverloadedRecordDot #-}

module AOC.Days.Day03
  ( solve
  ) where

-- import Debug.Trace (traceShowId)
import qualified Data.Set as Set
import Data.Set (Set)

import AOC.Utils (pairs)

data Input = Input {
    grid   :: Set (Int, Int)
  , width  :: Int
  , height :: Int
} deriving (Show)

solve :: String -> (String, String)
solve inputS = (show sol1, show sol2)
  where
    input = parse $ init inputS
    sol1 = part1 input
    sol2 = sol1 + part2 input

parse :: String -> Input
parse inputS = Input { grid = parseAux 0 0 inputS, width, height }
  where parseAux :: Int -> Int -> String -> Set (Int, Int)
        parseAux i j (x:xs)
          | x == '\n' = parseAux (i+1) 0 xs
          | x == '.'  = parseAux i (j+1) xs
          | otherwise = Set.insert (i,j) $ parseAux i (j+1) xs -- x == '#'
        parseAux _ _ [] = Set.empty
        width = length $ head $ lines inputS
        height = length $ lines inputS

part1 :: Input -> Int
part1 input = sum $ map squares $ Set.toList input.grid
  where squares :: (Int, Int) -> Int
        squares (i,j) = length $ filter id [squareThis i j (i+k) (j+k) | k <- [1..input.width-max i j-1]]
        squareThis i j i' j' = Set.member (i, j')  input.grid && 
                               Set.member (i', j)  input.grid && 
                               Set.member (i', j') input.grid

part2 :: Input -> Int
part2 input = length $ filter squares $ (filter validate) . pairs $ Set.toList input.grid
  where validate :: ((Int, Int), (Int, Int)) -> Bool
        validate ((i,j), (i',j')) = i < i' && j > j'
        squares ((i,j), (i',j')) = let di = i - i'
                                       dj = j - j'
                                   in 
                                   Set.member (i' + dj, j' - di) input.grid &&
                                   Set.member (i + dj, j - di)   input.grid
