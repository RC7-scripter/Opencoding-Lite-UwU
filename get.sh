#!/data/data/com.termux/files/usr/bin/bash
set -e
# </dev/null stops pkg from swallowing the rest of this script under "curl | bash"
pkg install -y git </dev/null
git clone https://github.com/YOUR_USERNAME/open-coding-lite "$HOME/open-coding-lite"
bash "$HOME/open-coding-lite/install.sh" </dev/null
