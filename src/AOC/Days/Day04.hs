module AOC.Days.Day04
  ( solve
  ) where

-- import Debug.Trace (traceShowId)
import qualified Data.Vector as V

type Input = [String]

solve :: String -> (String, String)
solve inputS = (show sol1, show sol2)
  where
    input = parse $ init inputS
    (sol1, sol2) = part1y2 input

part1y2 :: Input -> (Int, Int)
part1y2 input = (sum $ map getMinCode input, getMinCode $ concat input)
  where getMinCode barCode = getMinCodeAux 1 barCode
        getMinCodeAux num barCode = if printCode 0 (V.fromList $ take num barCode) barCode then num else getMinCodeAux (num+1) barCode

printCode :: Int -> V.Vector Char -> String -> Bool
printCode _ _ [] = True
printCode n pr (x:xs)
  | x == '?' || act == x = printCode (n + 1) pr xs
  | act == '?'           = printCode (n + 1) (pr V.// [(num, x)]) xs
  | otherwise            = False
  where
    num = mod n (V.length pr)
    act = pr V.! num

parse :: String -> Input
parse = lines
