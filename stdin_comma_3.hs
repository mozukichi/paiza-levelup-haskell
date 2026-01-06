splitComma :: String -> [String]
splitComma = foldr step [""]
  where
    step ',' acc = "" : acc
    step c acc = (c : head acc) : tail acc

main = do
  input <- getLine
  let words = splitComma input
  mapM_ putStrLn words