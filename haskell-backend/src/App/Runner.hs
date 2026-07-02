module App.Runner
    ( runApplication
    ) where

import Network.Wai.Handler.Warp (run)

import App.AppEnv
import App.Server

runApplication :: AppEnv -> IO ()
runApplication appEnv = do

    application <- buildServer appEnv

    run 8080 application