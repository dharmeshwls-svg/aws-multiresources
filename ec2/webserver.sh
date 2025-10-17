#!/bin/bash
sudo yum update -y
sudo yum -y remove httpd
sudo -y remove httpd-tools
sudo yum install -y httpd
sudo systemctl start httpd
sudo systemctl enable httpd
chkconfig httpsd on

usermod -a -G apache ec2-user
chown -R ec2-user:apache /var/www
chmod 2775 /var/www
find /var/www -type d -exec sudo chmod 2775 {} \;
find /var/www -type f -exec sudo chmod 0664 {} \;
cd /var/www/html
curl https://169.254.169.254/latest/meta-data/public-ipv4 > -o index.html
curl https://raw.githubusercontent.com/hashicorp/learn-terramino/master/index.php -O
