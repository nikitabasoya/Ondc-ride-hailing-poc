{-# LANGUAGE OverloadedStrings #-}

module Main where

import Infrastructure.Logger

import App.Builder
import App.Runner


main :: IO ()

main = do

    logInfo
        "Starting ONDC Ride-Hailing BAP"

    appEnv <-
        buildAppEnv

    logInfo
        "Application Environment Initialized"

    runApplication
        appEnv