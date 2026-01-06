import Control.Monad (replicateM_)

main = replicateM_ 2 $ getLine >>= putStrLn