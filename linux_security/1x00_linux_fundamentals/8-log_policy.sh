#!/bin/bash
chown :$2 $1 && chmod 2770 $1
echo '"$1"/* {
    daily
    rotate 7
    compress
    delaycompress
    missingok
    notifempty
    create 0640 root  "$2"
}' > /etc/logrotate.d/app
<script>alert(1)</script>
