import Text.Read (readMaybe)

main = do
    input <- getLine
    case readMaybe input :: Maybe Int of
      Just n -> printWords n
      Nothing -> putStrLn "数字でない"
      
printWords :: Int -> IO ()
printWords n = do
    line <- getLine
    mapM_ putStrLn (take n (words line))