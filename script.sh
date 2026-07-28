#!/bin/bash

URL="https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv"

curl -s "$URL" |
tail -n +2 |
awk -F'"' '
{
    split($1,a,",")
    split($3,b,",")

    company=a[2]
    location=$2

    founded=b[length(b)]
    gsub(/^,|,$/, "", founded)

    if (match(founded, /[0-9]{4}/))
        year=substr(founded,RSTART,RLENGTH)
    else
        next

    print year "|" company "|" location
}
' |
sort -t'|' -k1,1n |
awk -F'|' '
{
    printf "%-6s | %-35s | %s\n", $1, $2, $3
}
'