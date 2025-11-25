nohup ./mihomo-linux-amd64-v1.19.15 > /dev/null 2>&1 &
./mihomo-linux-amd64-v1.19.15


# Expose Port
export http_proxy=http://127.0.0.1:7895
export https_proxy=http://127.0.0.1:7895
export no_proxy="localhost, 127.0.0.1"
# Set Config
cd ~
cd mihomo
cp /remote-home/share/ppi/totoro_new.yaml /root/.config/mihomo/config.yaml
