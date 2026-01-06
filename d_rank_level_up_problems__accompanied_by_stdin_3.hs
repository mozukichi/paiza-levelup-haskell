import Text.Read (readMaybe)

main = do
  input <- getLine
  case getNumbers input of
    Just (a, b, c) -> do
      let n1 = 0
      let n2 = n1 + a
      let n3 = n2 * b
      let n4 = n3 `mod` c
      putStrLn $ show n4
    Nothing -> putStrLn "期待しないフォーマット"

getNumbers :: String -> Maybe (Int, Int, Int)
getNumbers input =
  case map readMaybe (words input) of
    [Just a, Just b, Just c] -> Just (a, b, c)
    _ -> Nothing