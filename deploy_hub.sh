#!/bin/bash
# stop the script if any fols command 
set -e
# create the group and user 
groupadd hub_admins
useradd -m -G hub_admins iot_admin
# Create the project directory
mkdir -p /srv/iot_hub
chown iot_admin:hub_admins /srv/iot_hub
chmod 775 /srv/iot_hub
# update packages and instal nginx 
apt update
DEBIAN_FRONTEND=noninteractive apt install nginx -y
# configure the firewall 
ufw default deny incoming
ufw allow 22/tcp
ufw allow 80/tcp
ufw --force enable
#add the IoT Hub page
echo "<h1>IoT Hub Dashboard - System Normal</h1>" > /srv/iot_hub/index.html
sed -i 's|root /var/www/html;|root /srv/iot_hub;|g' /etc/nginx/sites-available/default
# Enable and restart nginx
systemctl enable nginx
systemctl restart nginx
# Final check
if pgrep nginx > /dev/null; then
    echo -e "\e[32mSUCCESS: IoT Hub deployment completed successfully.\e[0m"
else
    echo -e "\e[31mERROR: IoT Hub deployment failed.\e[0m"
fi
