<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&height=220&color=5D4F85&text=Advent%20of%20Code%202026%20🎄%20λ&fontSize=42&fontColor=ffffff&fontAlignY=40" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Haskell-5D4F85?style=for-the-badge&logo=haskell&logoColor=white" alt="Haskell" />
  <img src="https://img.shields.io/badge/Advent_of_Code-2026-FFFF66?style=for-the-badge&logo=adventofcode&logoColor=000000" alt="Advent of Code 2026" />
</p>

---

## ⭐ Progress ⭐

| Day | Part 1 | Part 2 | Time |
| ---: | :----: | :----: | -------------: |
 | [01 : Dusty Shed](https://adventofcode.com/2026/day/1) | ⭐ | ⭐ | 1.85 ms |
 | [02 : Fulminating Farmland](https://adventofcode.com/2026/day/2) | ⭐ | ⭐ | 19.03 µs |
 | [03 : Foggy Forest](https://adventofcode.com/2026/day/3) | ⭐ | ⭐ | 31.28 ms |
| [Day 4: Perilous Pier](https://adventofcode.com/2026/day/4) | ⭐ | ⭐ | 13.22 ms |
| 05 | ☆ | ☆ | — |
| 06 | ☆ | ☆ | — |
| 07 | ☆ | ☆ | — |
| 08 | ☆ | ☆ | — |
| 09 | ☆ | ☆ | — |
| 10 | ☆ | ☆ | — |
| 11 | ☆ | ☆ | — |
| 12 | ☆ | ☆ | — |

---

## ▶ Run a Day

Put the input for each puzzle in the matching file:

```text
inputs/day01.txt
inputs/day02.txt
...
inputs/day12.txt
```

Run a day by passing its number:

```bash
cabal run AOC2026-Haskell -- 1
```

Output:

```text
Day 07
  Part 1: 123456
  Part 2: 987654
  Total : 1.25 ms
```

The input file is read before timing starts. Everything inside the day's `solve` function—including parsing—is measured.

---

## ⚡ Optimized Benchmark

To benchmark the complete solution for a day:

```bash
cabal run -fbenchmark AOC2026-Haskell -- --bench 1
```

Short form:

```bash
cabal run -fbenchmark AOC2026-Haskell -- -b 1
```

Benchmark mode recompiles the project with **GHC `-O2`**, performs one warm-up, then runs the complete pipeline **100 times**:

```text
solve input → (part 1, part 2)
```

It then calculates the mean of those 100 total times:

```text
Day 01 benchmark (100 full runs)
  Mean total: 517.85 µs
  Measures: complete solve call
  Updated: .aoc/timings.csv and README.md
```

The newest mean is automatically written into the progress table.

The private benchmark history lives in:

```text
.aoc/timings.csv
```

Each day keeps its **last 10 benchmark results**, oldest to newest:

```csv
day,run1,run2,run3,run4,run5,run6,run7,run8,run9,run10
1,520410,519880,518230,521090,517440,518010,516990,517820,518370,517850
```

---

## 📑 Summary 📑

### Day 1 — Dusty Shed
<details>
<summary>Show Day 1</summary>

**Status:** ⭐⭐

**Puzzle:** [Dusty Shed](https://adventofcode.com/2026/day/1)

**Approach:**  
Use a Map to store all the times each value has been repeated, then use foldl in the assoc list to get all the 3 max values and multiply them. Part 2 is really similar.

```haskell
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
```

</details>

---

### Day 2 — Fultimating Farmland
<details>
<summary>Show Day 2</summary>

**Status:** ⭐⭐

**Puzzle:** [Fulminating Farmland](https://adventofcode.com/2026/day/2)

**Approach:**  
It was very easy, but fun. I decided to hardcode the distances. That way, it would run pretty fast, and also noticed that the letter 'y' was not in the input. For part 2 you just need to notice that the solution is equal to the lenght of the input times 6 minus 5 (or in case you lack letter 'o' minus 4). Altough the problem is easy, you have to use your brain a little bit.

```haskell
part1 :: String -> Int
part1 [] = undefined
part1 [_] = 0
part1 (x:y:xs) = distance x y + part1 (y:xs)

part2 :: String -> Int
part2 input = 6 * length input - 5
```

</details>

---

### Day 3 — Foggy Forest
<details>
<summary>Show Day 3</summary>

**Status:** ☆☆

**Puzzle:** [Foggy Forest](https://adventofcode.com/2026/day/3)

**Approach:**  
This one suddenly amped the difficulty. I decided to store the '#' values in a Set cause I was smelling part2 from a mile away (and I was correct). The idea behind part2 is checking for each index all the index to the right and bottom to see if there is an square, and just filter and sum to get all the "vertical squares":

```haskell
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
```

Then, for part2 I make a list of all the pairs in the Set, and the filter them to only get pairs where the first coordinate is on top and to the right of the second coordinate. Then I check for each of these pairs if the rest of the square (calculating the coordinates analitically) is in the grid. That way we avoid duplicate squares.

```haskell
part2 :: Input -> Int
part2 input = length $ filter squares $ (filter validate) . pairs $ Set.toList input.grid
  where validate :: ((Int, Int), (Int, Int)) -> Bool
        validate ((i,j), (i',j')) = i < i' && j > j'
        squares ((i,j), (i',j')) = let di = i - i'
                                       dj = j - j'
                                   in 
                                   Set.member (i' + dj, j' - di) input.grid &&
                                   Set.member (i + dj, j - di)   input.grid
```

</details>

---

### Day 4 — Perilous Pier
<details>
<summary>Show Day 4</summary>

**Status:** ⭐⭐

**Puzzle:** [Perilous Pier](https://adventofcode.com/2026/day/4)

**Approach:**  
So this one I didn't super optimize, but it runs pretty quick. The idea is to compare each posible smaller string with the bigger one but looping. The characters need to be the same unless:

- There is a '?' in the print barcode. If it compares with another letter, we instantiate that '?' as the letter.

- If there is a '?' in the barcode. We just ignore it and assume the code is correct.

For part2 I used the same function, it was surprinsingly fast as I used an inmutable vector... but it worked

```haskell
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
```

</details>

---

### Day 5 — TBD
<details>
<summary>Show Day 5</summary>

**Status:** ☆☆

**Puzzle:** *TBD*

**Approach:**  
*Waiting for December 5th... 🎄*

**Notes:**
- TBD
- TBD

</details>

---

### Day 6 — TBD
<details>
<summary>Show Day 6</summary>

**Status:** ☆☆

**Puzzle:** *TBD*

**Approach:**  
*Waiting for December 6th... 🎄*

**Notes:**
- TBD
- TBD

</details>

---

### Day 7 — TBD
<details>
<summary>Show Day 7</summary>

**Status:** ☆☆

**Puzzle:** *TBD*

**Approach:**  
*Waiting for December 7th... 🎄*

**Notes:**
- TBD
- TBD

</details>

---

### Day 8 — TBD
<details>
<summary>Show Day 8</summary>

**Status:** ☆☆

**Puzzle:** *TBD*

**Approach:**  
*Waiting for December 8th... 🎄*

**Notes:**
- TBD
- TBD

</details>

---

### Day 9 — TBD
<details>
<summary>Show Day 9</summary>

**Status:** ☆☆

**Puzzle:** *TBD*

**Approach:**  
*Waiting for December 9th... 🎄*

**Notes:**
- TBD
- TBD

</details>

---

### Day 10 — TBD
<details>
<summary>Show Day 10</summary>

**Status:** ☆☆

**Puzzle:** *TBD*

**Approach:**  
*Waiting for December 10th... 🎄*

**Notes:**
- TBD
- TBD

</details>

---

### Day 11 — TBD
<details>
<summary>Show Day 11</summary>

**Status:** ☆☆

**Puzzle:** *TBD*

**Approach:**  
*Waiting for December 11th... 🎄*

**Notes:**
- TBD
- TBD

</details>

---

### Day 12 — TBD
<details>
<summary>Show Day 12</summary>

**Status:** ☆☆

**Puzzle:** *TBD*

**Approach:**  
*Waiting for December 12th... 🎄*

**Notes:**
- TBD
- TBD

</details>

---

<p align="center">
  ⭐ · <code>folding around</code> · ⭐
</p>
