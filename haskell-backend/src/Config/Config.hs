module Config.Config where

data AppConfig = AppConfig
  { appPort :: Int
  , dbHost :: String
  , dbPort :: String
  , dbName :: String
  , dbUser :: String
  , dbPassword :: String
  }