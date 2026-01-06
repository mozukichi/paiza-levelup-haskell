main = do
  let (quotient, remainder) = 437326 `divMod` 9085
  putStrLn $ unwords [show quotient, show remainder]