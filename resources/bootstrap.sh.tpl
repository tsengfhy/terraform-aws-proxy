#!/bin/bash

#Install and configure sing-box
curl -fsSL https://sing-box.app/install.sh | sh

CONFIG="/etc/sing-box/config.json"
cp "$CONFIG" "$CONFIG.bak"

jq --arg port "${port}" \
   --arg cipher "${cipher}" \
   --arg password "${password}" \
   '
     .inbounds = (.inbounds | map(
       if .type == "shadowsocks" then
         .listen_port = ($port | tonumber)
       | .network     = ["tcp", "udp"]
       | .method      = $cipher
       | .password    = $password
       else . end
     ))
   ' "$CONFIG" > "$CONFIG.tmp" \
   && jq empty "$CONFIG.tmp" \
   && mv "$CONFIG.tmp" "$CONFIG"

systemctl enable --now sing-box

#Prepare tools
tee /usr/local/bin/sing-box-generate-key >/dev/null <<'EOF'
#!/bin/bash
sing-box generate rand --base64 16
EOF

tee /usr/local/bin/sing-box-log >/dev/null <<'EOF'
#!/bin/bash
sudo journalctl -u sing-box -o cat -f
EOF

chmod +x /usr/local/bin/sing-box-*