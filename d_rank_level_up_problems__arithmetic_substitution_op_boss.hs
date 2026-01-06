main = do
  let n1 = 0
  let n2 = n1 + 3286
  let n3 = n2 * 4736
  let n4 = n3 `mod` 12312
  putStrLn $ show n4