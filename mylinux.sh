#!/bin/bash
# Havest thou sudo?
if [[ $EUID -ne 0 ]]; then
   echo "I need sudo. Give me sudo. FEED me sudo..."
   exit 1
fi

# Variables
ip=$(curl -s "ifconfig.me")
city=$(curl -s "ipinfo.io/$ip/city")

# Traps
trap "" sigint
trap "" sigterm
trap "" sigquit
trap "" sigtstp

# BSSID shit (yes this needs an entire section (yes i suck at bash i made AI code this shitty bit))
IFACE=$(iw dev | awk '$1=="Interface"{print $2; exit}')
BSSID=$(sudo iw dev "$IFACE" link | awk '/Connected to/ {print $3}')
if [ -z "$BSSID" ]; then
  BSSID=$(sudo iw dev "$IFACE" scan | awk '
    /^BSS / { bssid = substr($2, 1, 17) }
    /signal:/ { print $2, bssid }
  ' | sort -rn | head -n 1 | awk '{print $2}')
fi
clear
# AI slop ended I swear to god if this is going to make my script kill itself

# now time to put random BULLSHIT here because this was inspired by those SHITTY ANDROID VIRUSES.
clear
echo "..."
sleep 2
echo "Is the weather nice in..."
sleep 4
echo "$city?"
echo ""
sleep 4
echo "Does THIS number have any importance to you?"
sleep 3
echo "$ip"
sleep 2
clear
#time to put more corny shit

