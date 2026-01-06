import Text.Read (readMaybe)

splitComma :: String -> [String]
splitComma = foldr step [""]
  where
    step ',' acc = "" : acc
    step c acc = (c : head acc) : tail acc

main :: IO ()
main = do
  count <- getLine
  case readMaybe count :: Maybe Int of
    Just n -> do
      input <- getLine
      let words = take n (splitComma input)
      mapM_ putStrLn words
    Nothing -> putStrLn "数字でない"