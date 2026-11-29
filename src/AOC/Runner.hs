module AOC.Runner
  ( BenchmarkResult (..)
  , RunResult (..)
  , benchmarkDay
  , inputPath
  , runDay
  , updateReadmeTiming
  , writeBenchmarkResult
  ) where

import AOC.Day (Day, Solution)
import Control.DeepSeq (force)
import Control.Exception (evaluate)
import Data.List (intercalate)
import GHC.Clock (getMonotonicTimeNSec)
import System.Directory (createDirectoryIfMissing, doesFileExist)
import Text.Printf (printf)

data RunResult = RunResult
  { answer1 :: String
  , answer2 :: String
  , totalNs :: Integer
  }
  deriving (Show)

data BenchmarkResult = BenchmarkResult
  { benchmarkDayNumber :: Int
  , meanTotalNs :: Integer
  }
  deriving (Show)

inputPath :: Int -> FilePath
inputPath dayNumber = printf "inputs/day%02d.txt" dayNumber

runDay :: Day -> String -> IO RunResult
runDay solve input = do
  ((a1, a2), elapsed) <- timedSolution solve input
  pure RunResult {answer1 = a1, answer2 = a2, totalNs = elapsed}

benchmarkDay :: Int -> Int -> Day -> String -> IO BenchmarkResult
benchmarkDay dayNumber runs solve input = do
  _ <- timedSolution solve input
  times <- sequence [snd <$> timedSolution solve input | _ <- [1 .. runs]]
  pure
    BenchmarkResult
      { benchmarkDayNumber = dayNumber
      , meanTotalNs = sum times `div` fromIntegral (length times)
      }

timedSolution :: Day -> String -> IO (Solution, Integer)
timedSolution solve input = do
  start <- getMonotonicTimeNSec
  result <- evaluate (force (solve input))
  end <- getMonotonicTimeNSec
  pure (result, toInteger (end - start))
{-# NOINLINE timedSolution #-}

writeBenchmarkResult :: FilePath -> BenchmarkResult -> IO ()
writeBenchmarkResult path result = do
  createDirectoryIfMissing True ".aoc"
  exists <- doesFileExist path
  old <-
    if exists
      then do
        contents <- readFile path
        length contents `seq` pure (lines contents)
      else pure []
  let header = intercalate "," ("day" : ["run" ++ show n | n <- [1 .. 10 :: Int]])
      body = dropHeader old
      previous = maybe [] parseHistoryRow (findDayRow result body)
      history = takeLast 10 (previous ++ [meanTotalNs result])
      newRow = benchmarkCsvRow result history
      keptRows = filter (not . sameDay result) body
  writeFile path (unlines (header : keptRows ++ [newRow]))
  where
    dropHeader [] = []
    dropHeader (x : xs)
      | take 4 x == "day," = xs
      | otherwise = x : xs

findDayRow :: BenchmarkResult -> [String] -> Maybe String
findDayRow result = findFirst (sameDay result)

findFirst :: (a -> Bool) -> [a] -> Maybe a
findFirst _ [] = Nothing
findFirst predicate (x : xs)
  | predicate x = Just x
  | otherwise = findFirst predicate xs

sameDay :: BenchmarkResult -> String -> Bool
sameDay result row =
  case break (== ',') row of
    (dayText, _) -> dayText == show (benchmarkDayNumber result)

parseHistoryRow :: String -> [Integer]
parseHistoryRow row =
  case splitOnComma row of
    _dayText : values -> mapMaybeReadInteger (dropLegacyRunsColumn values)
    [] -> []
  where
    dropLegacyRunsColumn [runsText, totalText]
      | runsText == "100" = [totalText]
    dropLegacyRunsColumn values = values

mapMaybeReadInteger :: [String] -> [Integer]
mapMaybeReadInteger = foldr step []
  where
    step text acc =
      case reads text of
        [(value, "")] -> value : acc
        _ -> acc

splitOnComma :: String -> [String]
splitOnComma [] = [""]
splitOnComma (c : cs)
  | c == ',' = "" : splitOnComma cs
  | otherwise =
      case splitOnComma cs of
        [] -> [[c]]
        x : xs -> (c : x) : xs

takeLast :: Int -> [a] -> [a]
takeLast count xs = drop (max 0 (length xs - count)) xs

benchmarkCsvRow :: BenchmarkResult -> [Integer] -> String
benchmarkCsvRow BenchmarkResult {benchmarkDayNumber} history =
  intercalate "," (show benchmarkDayNumber : map show history)

updateReadmeTiming :: FilePath -> BenchmarkResult -> IO ()
updateReadmeTiming path result = do
  exists <- doesFileExist path
  if not exists
    then pure ()
    else do
      contents <- readFile path
      let newContents = unlines (map updateLine (lines contents))
      length newContents `seq` writeFile path newContents
  where
    dayCell = printf "%02d" (benchmarkDayNumber result)
    total = formatDurationNs (meanTotalNs result)
    updateLine line =
      case splitPipeRow line of
        Just cells
          | length cells == 6
          , trim (cells !! 1) == dayCell ->
              intercalate " | "
                [ ""
                , dayCell
                , trim (cells !! 2)
                , trim (cells !! 3)
                , total
                , ""
                ]
        _ -> line

splitPipeRow :: String -> Maybe [String]
splitPipeRow line
  | '|' `elem` line = Just (splitOnPipe line)
  | otherwise = Nothing

splitOnPipe :: String -> [String]
splitOnPipe [] = [""]
splitOnPipe (c : cs)
  | c == '|' = "" : splitOnPipe cs
  | otherwise =
      case splitOnPipe cs of
        [] -> [[c]]
        x : xs -> (c : x) : xs

trim :: String -> String
trim = reverse . dropWhile (== ' ') . reverse . dropWhile (== ' ')

formatDurationNs :: Integer -> String
formatDurationNs ns
  | ns < 1_000 = printf "%d ns" ns
  | ns < 1_000_000 = printf "%.2f µs" (fromIntegral ns / 1_000 :: Double)
  | ns < 1_000_000_000 = printf "%.2f ms" (fromIntegral ns / 1_000_000 :: Double)
  | otherwise = printf "%.3f s" (fromIntegral ns / 1_000_000_000 :: Double)
