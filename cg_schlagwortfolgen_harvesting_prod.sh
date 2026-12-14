#!/bin/sh

Metafacture_Runner=$1

# Only downloads the file if the download file is newer than the older version
echo "Download current CG Manifestation Marc Dump" && date
cd prod/harvest/
wget -N https://data.dnb.de/culturegraph/aggregate_20260901_cgmnf.marcxml.gz --user-agent="hbz/schlagwortfolgen-harvester"
cd ../..

echo "Start CG Manifestation Schlagwortfolgen Extracting" && date
$Metafacture_Runner -f cg_prod.flux -v TIMESTAMP="1"

echo "Done: CG Manifestation Schlagwortfolgen Harvesting" && date