import Control.Monad (replicateM_)
import Text.Read (readMaybe)

main = do
  count <- getLine
  case readMaybe count :: Maybe Int of
    Just n -> replicateM_ n (getLine >>= putStrLn)
    Nothing -> putStrLn "整数ではない"