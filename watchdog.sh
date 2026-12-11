#!/bin/bash
status=$(systemctl is-system-running)
SCRIPTDIR=/etc/watchdog/
msg="$(hostname) is $status - $(date +"%D %T %Z")"
echo -e "\n>>> $msg \n"
if [ -f ${SCRIPTDIR}/${status} -a -x ${SCRIPTDIR}/${status} ]
then
    ${SCRIPTDIR}/${status} ${msg}
fi
