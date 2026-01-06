main = do
    input <- getLine
    mapM_ putStrLn (words input)