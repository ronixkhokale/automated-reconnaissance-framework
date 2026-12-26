#!/bin/bash

# Author: Ronit Khokale
# Automated Reconnaissance
# For authorized security testing only

if [ -z "$1" ]; then
    echo "Usage: $0 <authorized-domain>"
    exit 1
fi

domain="$1"
folder="${domain}_recon"

mkdir -p "$folder"

echo "[+] Recon started for $domain"

# Step 1: Subdomain Enumeration
subfinder -d "$domain" -o "$folder/subs.txt"
assetfinder --subs-only "$domain" > "$folder/assetfinder.txt"

# Step 2: Merge Subdomains
cat "$folder/subs.txt" "$folder/assetfinder.txt" |
    sort -u > "$folder/all_subs.txt"

# Step 3: Live Host Detection
httpx -l "$folder/all_subs.txt" -silent -o "$folder/live.txt"

# Step 4: Clean URLs
sed 's|https\?://||g' "$folder/live.txt" |
    sort -u > "$folder/clean.txt"

# Step 5: Port Scanning
naabu -list "$folder/clean.txt" -o "$folder/ports.txt"

echo "[+] Recon complete. Results saved in $folder/"
