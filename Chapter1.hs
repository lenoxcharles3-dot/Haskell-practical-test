import Data.List (sortBy)

-- HC1T1 - Task 1: Function Composition
double :: Num a => a -> a
double x = x * 2

increment :: Num a => a -> a
increment x = x + 1

doubleThenIncrement :: Num a => a -> a
doubleThenIncrement = increment . double

-- HC1T2 - Task 2: Pure Function Example
circleArea :: Floating a => a -> a
circleArea radius = pi * radius * radius

-- HC1T3 - Task 3: Checking if a Number is Greater than 18
greaterThan18 :: (Ord a, Num a) => a -> Bool
greaterThan18 x = x > 18

-- HC1T4 - Task 4: Composing a Function to Process Player Data
extractPlayers :: [(String, Int)] -> [String]
extractPlayers = map fst

sortByScore :: [(String, Int)] -> [(String, Int)]
sortByScore = reverse . sortBy (\(_, s1) (_, s2) -> compare s1 s2)

topThree :: [(String, Int)] -> [(String, Int)]
topThree = take 3

getTopThreePlayers :: [(String, Int)] -> [String]
getTopThreePlayers = extractPlayers . topThree . sortByScore

-- HC1T5 - Task 5: Laziness in Haskell
infiniteNumbers :: [Integer]
infiniteNumbers = [1..]

takeN :: Int -> [Integer]
takeN n = take n infiniteNumbers

-- HC1T6 - Task 6: Using Type Signatures
addNumbers :: Int -> Int -> Int
addNumbers x y = x + y

-- HC1T7 - Task 7: Converting Fahrenheit to Celsius
fToC :: Floating a => a -> a
fToC f = (f - 32) * 5 / 9

-- HC1T8 - Task 8: Higher-Order Functions
applyTwice :: (a -> a) -> a -> a
applyTwice f x = f (f x)

-- Main function demonstrating each task
main :: IO ()
main = do
  putStrLn "HC1T1 - doubleThenIncrement 5:"
  print $ doubleThenIncrement 5 -- (5*2)+1 = 11

  putStrLn "\nHC1T2 - circleArea with radius 3:"
  print $ circleArea 3 -- ~28.27

  putStrLn "\nHC1T3 - greaterThan18 with 20:"
  print $ greaterThan18 20 -- True

  putStrLn "\nHC1T4 - getTopThreePlayers:"
  let players = [("Alice", 50), ("Bob", 70), ("Charlie", 60), ("Dave", 40)]
  print $ getTopThreePlayers players -- ["Bob", "Charlie", "Alice"]

  putStrLn "\nHC1T5 - takeN 5 from infiniteNumbers:"
  print $ takeN 5 -- [1,2,3,4,5]

  putStrLn "\nHC1T6 - addNumbers 7 8:"
  print $ addNumbers 7 8 -- 15

  putStrLn "\nHC1T7 - fToC 100 (Fahrenheit to Celsius):"
  print $ fToC 100 -- 37.777...

  putStrLn "\nHC1T8 - applyTwice (*2) to 3:"
  print $ applyTwice (*2) 3 -- 12 (3*2=6, 6*2=12)
