import Control.Monad (replicateM_)

main = replicateM_ 3 (getLine >>= putStrLn)