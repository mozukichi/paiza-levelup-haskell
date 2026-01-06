import Text.Read (readMaybe)

getCounts :: String -> Maybe [Int]
getCounts input = traverse readMaybe (words input)

main = do
  input <- getLine
  case getCounts input of
    Just [a, b, c] -> putStrLn $ show (a - b + c)
    _ -> putStrLn "期待しない入力内容"