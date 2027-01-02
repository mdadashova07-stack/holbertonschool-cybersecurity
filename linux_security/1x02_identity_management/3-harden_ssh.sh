
#!/bin/bash

CONFIG="$1"

if [[ -z "$CONFIG" || ! -f "$CONFIG" ]]; then
    echo "Error: Configuration file not found"
    exit 1
fi

BACKUP=$(mktemp)
cp -p "$CONFIG" "$BACKUP"

TMP=$(mktemp)

awk '
BEGIN {
    print "PermitRootLogin no"
    print "PasswordAuthentication no"
    print "PubkeyAuthentication yes"
}

{
    if ($0 ~ /^[[:space:]]*#?[[:space:]]*(PermitRootLogin|PasswordAuthentication|PubkeyAuthentication)([[:space:]]|$)/)
        next

    print
}
' "$CONFIG" > "$TMP"

cat "$TMP" > "$CONFIG"
rm -f "$TMP"

if sshd -t -f "$CONFIG"; then
    echo "SSH configuration is valid."
    systemctl reload ssh
    echo "SSH service reloaded."
    rm -f "$BACKUP"
else
    echo "Invalid SSH configuration. Restoring backup."
    cat "$BACKUP" > "$CONFIG"
    rm -f "$BACKUP"
    exit 1
fi
