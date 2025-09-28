#!/bin/bash
VAULT_DIR="$HOME/secure_vault"
if [ ! -d "$VAULT_DIR" ]; then
  echo "❌ Error: secure_vault does not exist. Run vault_setup.sh first."
  exit 1
fi

update_permission() {
  local file=$1
  local default_perm=$2
  echo ""
  echo "Current permissions for $file:"
  ls -l "$VAULT_DIR/$file"
  read -p "Enter new permission for $file (default $default_perm) or press Enter to accept: " perm
  if [ -z "$perm" ]; then
    perm=$default_perm
  fi
  chmod "$perm" "$VAULT_DIR/$file" 2>/dev/null
  if [ $? -ne 0 ]; then
    echo "⚠️ Could not apply permission '$perm' to $file — make sure you entered a numeric mode like 600."
  else
    echo "Updated $file permissions to $perm"
  fi
}

update_permission "keys.txt" 600
update_permission "secrets.txt" 640
update_permission "logs.txt" 644

echo ""
echo "✅ Final Vault File Permissions:"
ls -l "$VAULT_DIR"
