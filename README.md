# Shell Assignment

## Overview

This project contains a shell script that fetches the S&P 500 companies dataset from a public CSV URL and displays:

- Company Name
- Headquarters Location
- Founded Year

The output is sorted in ascending order by founded year.

## Dataset

The script uses the following dataset:

https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv

## Requirements

- Bash shell
- curl
- awk
- sort

## How to Run

1. Make the script executable:

```bash
chmod +x script.sh
```

2. Run the script:

```bash
./script.sh
```

## Output Format

```text
1802   | DuPont                              | Wilmington, Delaware
1837   | Procter & Gamble                    | Cincinnati, Ohio
1849   | Pfizer                              | New York, New York
1851   | Wells Fargo                         | San Francisco, California
...
```

Where:

- Column 1: Founded Year
- Column 2: Company Name
- Column 3: Headquarters Location

## Approach

1. Fetch the CSV data using `curl`.
2. Skip the header row.
3. Extract the company name, headquarters location, and founded year.
4. Handle quoted CSV fields containing commas.
5. Sort the records by founded year.
6. Display the formatted output.

## Project Structure

```text
Shell-assignment/
├── script.sh
└── README.md
```