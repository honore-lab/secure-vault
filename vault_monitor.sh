#!/bin/bash
VAULT_DIR="$HOME/secure_vault"
REPORT="$VAULT_DIR/vault_report.txt"

if [ ! -d "$VAULT_DIR" ]; then
  echo "❌ Error: secure_vault does not exist. Run vault_setup.sh first."
  exit 1
fi

echo "===== Vault Security Report =====" > "$REPORT"
for filepath in "$VAULT_DIR"/*; do
  [ -f "$filepath" ] || continue
  fname=$(basename "$filepath")
  # size (bytes)
  size=$(stat -c%s "$filepath" 2>/dev/null || wc -c < "$filepath")
  # last modified
  modified=$(stat -c%y "$filepath" 2>/dev/null | cut -d. -f1 || date -r "$filepath" +"%Y-%m-%d %H:%M:%S")
  perms=$(stat -c%A "$filepath" 2>/dev/null || ls -l "$filepath" | awk '{print $1}')
  numeric_perm=$(stat -c%a "$filepath" 2>/dev/null || echo "000")

  echo "File: $fname" >> "$REPORT"
  echo "Size: $size bytes" >> "$REPORT"
  echo "Last Modified: $modified" >> "$REPORT"
  echo "Permissions: $perms" >> "$REPORT"

  if [ "$numeric_perm" -gt 644 ] 2>/dev/null; then
    echo "⚠️ SECURITY RISK DETECTED" >> "$REPORT"
  fi
  echo "-----------------------------" >> "$REPORT"
done

echo "✅ Vault security report created at $REPORT"
