apt update
apt upgrade -y
apt install sudo micro duf ncdu htop zip unzip fail2ban btop -y

apt install ca-certificates curl -y
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
chmod a+r /etc/apt/keyrings/docker.asc

echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  tee /etc/apt/sources.list.d/docker.list > /dev/null

apt update
apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y

curl -s https://packagecloud.io/install/repositories/ookla/speedtest-cli/script.deb.sh | bash
apt install speedtest -y

wget https://github.com/fastfetch-cli/fastfetch/releases/download/2.52.0/fastfetch-linux-amd64.deb
dpkg -i fastfetch-linux-amd64.deb
rm fastfetch-linux-amd64.deb

wget -0 https://raw.githubusercontent.com/sectensee/debian_init/main/.bashrc

cd /etc/fail2ban/
wget -0 https://raw.githubusercontent.com/sectensee/debian_init/main/fail2ban.conf
wget -0 https://raw.githubusercontent.com/sectensee/debian_init/main/jail.conf
wget -0 https://raw.githubusercontent.com/sectensee/debian_init/main/jail.local
cd && sudo systemctl restart fail2ban

reboot