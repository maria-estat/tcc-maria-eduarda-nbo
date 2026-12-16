library(DBI)
library(duckdb)

con <- dbConnect(duckdb(), dbdir = "santander.duckdb")

dbExecute(con, "
  COPY (
    SELECT * FROM read_csv('train_ver2.csv',
                           all_varchar = true,
                           header = true,
                           ignore_errors = true)
  ) TO 'train.parquet' (FORMAT PARQUET, COMPRESSION ZSTD)
")
