import Text.Read (readMaybe)

main = do
  input <- getLine
  putStrLn $ case readMaybe input of
    Just n -> if n <= 100 then "YES" else "NO"
    Nothing -> "入力が整数ではない"