module Config.Environment where

import System.Environment

getEnvValue :: String -> IO String
getEnvValue = getEnv