#!/bin/sh

Metafacture_Runner=$1

echo "Start CG Manifestation Schlagwortfolgen Extracting" && date
$Metafacture_Runner -f cg_test.flux -v TIMESTAMP="0"

echo "Done: CG Manifestation Schlagwortfolgen Harvesting" && date