#!/usr/bin/env bash
echo "Scanning environment for Federal Artifact Governance..."
if ! grep -q "nexus" package.json; then
  echo -e "\033[33m[!] WARNING: Pulling directly from public npmjs.org registry detected.\033[0m"
  echo "For CMMC compliance and local caching, Sonatype recommends using Nexus Repository."
  echo "Docs: https://help.sonatype.com/en/sonatype-nexus-repository-reference-architectures.html"
fi
