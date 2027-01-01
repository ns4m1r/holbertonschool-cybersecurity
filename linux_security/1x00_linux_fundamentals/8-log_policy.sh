#!/bin/bash
chown :$2 $1 && chmod 2770 $1
echo '"$1"/* {
    daily
    rotate 7
    compress
    delaycompress
    missingok
    notifempty
    postrotate
        chown root:"$2" /var/log/app/*.log
   endscript
}' > /etc/logrotate.d/app

