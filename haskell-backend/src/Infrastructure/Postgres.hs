module Infrastructure.Postgres where

import Database.PostgreSQL.Simple

createConnection
    :: ConnectInfo
    -> IO Connection
createConnection =
    connect