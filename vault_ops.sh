#!/bin/bash
VAULT_DIR="$HOME/secure_vault"
if [ ! -d "$VAULT_DIR" ]; then
  echo "❌ Error: secure_vault does not exist. Run vault_setup.sh first."
  exit 1
fi

while true; do
  echo ""
  echo "===== Secure Vault Menu ====="
  echo "1) Add Secret"
  echo "2) Update Secret"
  echo "3) Add Log Entry"
  echo "4) Access Keys"
  echo "5) Exit"
  echo "============================="
  read -p "Choose an option [1-5]: " choice

  case $choice in
    1)
      read -p "Enter new secret (single-line): " secret
      echo "$secret" >> "$VAULT_DIR/secrets.txt"
      echo "✅ Secret added."
      ;;
    2)
      read -p "Enter exact text to find (case-sensitive): " old
      read -p "Enter replacement text: " new
      if grep -qF -- "$old" "$VAULT_DIR/secrets.txt"; then
        # use -i.bak for compatibility, then remove .bak
        sed -i.bak "0,/$old/{s/$old/$new/}" "$VAULT_DIR/secrets.txt"
        rm -f "$VAULT_DIR/secrets.txt.bak"
        echo "✅ Secret updated (first match replaced)."
      else
        echo "❌ No match found."
      fi
      ;;
    3)
      read -p "Enter log message (press Enter to use default): " msg
      if [ -z "$msg" ]; then
        msg="Log entry"
      fi
      echo "$(date +"%Y-%m-%d %H:%M:%S") - $msg" >> "$VAULT_DIR/logs.txt"
      echo "✅ Log entry added."
      ;;
    4)
      echo "ACCESS DENIED 🚫"
      ;;
    5)
      echo "👋 Exiting Secure Vault."
      exit 0
      ;;
    *)
      echo "❌ Invalid option."
      ;;
  esac
done
