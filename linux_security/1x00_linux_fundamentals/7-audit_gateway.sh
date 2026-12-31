#!/bin/bash
AUDITOR="$1"
cat > /usr/local/bin/audit-read-secret <<'WRAP'
#!/bin/bash
cat "${1:-/var/www/html/secret_config.php}"
WRAP
chown root:root /usr/local/bin/audit-read-secret
chmod 755 /usr/local/bin/audit-read-secret
echo "$AUDITOR ALL=(root) NOPASSWD: /usr/local/bin/audit-read-secret" > /etc/sudoers.d/audit-read-secret
chmod 440 /etc/sudoers.d/audit-read-secret
