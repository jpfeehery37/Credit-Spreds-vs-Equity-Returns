# ==========================================
# 01_import.R
# Import raw financial data
# ==========================================

library(data.table)

# Inspect available datasets
list.files("data/raw")

data <- fread("data/raw/kd9hvkwcyce7atyj.csv")

# Inspect dataset
dim(data)
names(data)
head(data)


trace_raw <- fread("data/raw/kd9hvkwcyce7atyj.csv")

# Number of unique bonds
uniqueN(trace_raw$cusip_id)

# Date range
range(trace_raw$trd_exctn_dt)

# Records by company identifier
trace_raw[, .N, by = .(issuer = substr(cusip_id, 1, 6))]

# Missing yields
sum(is.na(trace_raw$yld_pt))

# Trade status distribution
table(trace_raw$trc_st)