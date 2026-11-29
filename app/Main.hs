{-# LANGUAGE CPP #-}

module Main (main) where

import AOC.Registry (lookupDay)
import AOC.Runner
  ( BenchmarkResult (..)
  , RunResult (..)
  , benchmarkDay
  , inputPath
  , runDay
  , updateReadmeTiming
  , writeBenchmarkResult
  )
import Control.Monad (unless)
import System.Environment (getArgs)
import System.Exit (die)
import Text.Printf (printf)

benchmarkIterations :: Int
benchmarkIterations = 100

main :: IO ()
main = do
  args <- getArgs
  case args of
    [dayText] -> parseDay dayText >>= runNormal
    ["--bench", dayText] -> parseDay dayText >>= runBenchmark
    ["-b", dayText] -> parseDay dayText >>= runBenchmark
    _ -> die usage

runNormal :: Int -> IO ()
runNormal dayNumber = do
  day <- maybe (die "Day must be between 1 and 12.") pure (lookupDay dayNumber)
  input <- readFile (inputPath dayNumber)
  RunResult {answer1, answer2, totalNs} <- runDay day input
  printf "Day %02d\n" dayNumber
  putStrLn $ "  Part 1: " ++ answer1
  putStrLn $ "  Part 2: " ++ answer2
  printf "  Total : %s\n" (formatDuration totalNs)

runBenchmark :: Int -> IO ()
runBenchmark dayNumber = do
#ifndef BENCHMARK_BUILD
  _ <- die "Benchmark mode must be compiled with the Cabal benchmark flag. Use: cabal run -fbenchmark AOC2026-Haskell -- --bench DAY"
#endif
  day <- maybe (die "Day must be between 1 and 12.") pure (lookupDay dayNumber)
  input <- readFile (inputPath dayNumber)
  result@BenchmarkResult {meanTotalNs} <- benchmarkDay dayNumber benchmarkIterations day input
  writeBenchmarkResult ".aoc/timings.csv" result
  updateReadmeTiming "README.md" result
  printf "Day %02d benchmark (%d full runs)\n" dayNumber benchmarkIterations
  printf "  Mean total: %s\n" (formatDuration meanTotalNs)
  putStrLn "  Includes: parsing + part 1 + part 2"
  putStrLn "  Updated: .aoc/timings.csv and README.md"

parseDay :: String -> IO Int
parseDay text =
  case reads text of
    [(dayNumber, "")] -> do
      unless (dayNumber >= 1 && dayNumber <= 12) (die "Day must be between 1 and 12.")
      pure dayNumber
    _ -> die "Expected a day number between 1 and 12."

formatDuration :: Integer -> String
formatDuration ns
  | ns < 1_000 = printf "%d ns" ns
  | ns < 1_000_000 = printf "%.2f µs" (fromIntegral ns / 1_000 :: Double)
  | ns < 1_000_000_000 = printf "%.2f ms" (fromIntegral ns / 1_000_000 :: Double)
  | otherwise = printf "%.3f s" (fromIntegral ns / 1_000_000_000 :: Double)

usage :: String
usage = unlines
  [ "Usage:"
  , "  cabal run AOC2026-Haskell -- DAY"
  , "  cabal run -fbenchmark AOC2026-Haskell -- --bench DAY"
  , ""
  , "DAY must be between 1 and 12."
  ]
