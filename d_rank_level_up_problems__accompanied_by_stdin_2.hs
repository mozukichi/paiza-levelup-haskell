import Text.Read (readMaybe)

main = do
  input <- getLine
  let numbers = map readMaybe $ words input :: [Maybe Int]
  case numbers of
    [a, b] -> do
      case (a, b) of
        (Just a, Just b) -> do
          putStrLn $ unwords [show (a - b), show (a * b)]
        _ -> putStrLn "数字でない"
    _ -> putStrLn "要素数が異なる"