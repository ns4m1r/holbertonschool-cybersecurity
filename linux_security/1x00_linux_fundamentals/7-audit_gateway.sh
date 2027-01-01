#!/bin/bash
echo -e "#!/bin/bash\n/usr/bin/cat /var/www/html/secret_config.php"  > /usr/local/bin/audit-read-secret && chown root:root /usr/local/bin/audit-read-secret && chmod 755 /usr/local/bin/audit-read-secret && echo "$1 ALL=(root) NOPASSWD: /usr/local/bin/audit-read-secret" > /etc/sudoers.d/auditor && chmod 440 /etc/sudoers.d/auditor
