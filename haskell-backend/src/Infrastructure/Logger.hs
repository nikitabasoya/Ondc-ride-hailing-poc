module Infrastructure.Logger where

logInfo :: String -> IO ()
logInfo msg =
    putStrLn ("[INFO] " ++ msg)

logError :: String -> IO ()
logError msg =
    putStrLn ("[ERROR] " ++ msg)