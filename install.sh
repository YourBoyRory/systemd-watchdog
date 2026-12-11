#!/bin/bash
sudo -v || exit

if [[ "$1" == "-u" ]]; then
    # Uninstall watchdog script
    sudo rm /usr/local/bin/watchdog-get-status
    sudo rm -rf /etc/watchdog/
    # Uninstall Systemd service
    sudo systemctl disable --now watchdog.timer
    sudo rm /etc/systemd/system/watchdog.service
    sudo rm /etc/systemd/system/watchdog.timer
    sudo systemctl daemon-reload
else
    # install watchdog script
    sudo cp ./watchdog.sh /usr/local/bin/watchdog-get-status
    sudo chmod 755 /usr/local/bin/watchdog-get-status
    sudo mkdir -p /etc/watchdog/
    sudo touch /etc/watchdog/email_list
    sudo chmod 664 /etc/watchdog/email_list
    sudo cp ./degraded /etc/watchdog/degraded
    sudo chmod 755 /etc/watchdog/degraded
    # Install Systemd service
    sudo cp ./watchdog.service /etc/systemd/system/watchdog.service
    sudo chmod 664 /etc/systemd/system/watchdog.service
    sudo cp ./watchdog.timer /etc/systemd/system/watchdog.timer
    sudo chmod 664 /etc/systemd/system/watchdog.timer
    sudo systemctl daemon-reload
    sudo systemctl enable --now watchdog.timer
fi
