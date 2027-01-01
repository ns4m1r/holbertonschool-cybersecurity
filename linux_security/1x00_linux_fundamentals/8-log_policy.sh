#!/bin/bash
chown :$2 $1 && chmod 2770 $1
echo '"$1"/* {
    daily
    rotate 7
    compress
    delaycompress
    missingok
    notifempty
    create 0640 root www-data
}' > /etc/logrotate.d/app
