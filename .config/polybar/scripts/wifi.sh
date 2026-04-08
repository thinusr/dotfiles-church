#!/bin/bash

color_off="#cc241d"
color_on="#f8f8f2"
icon_off=""
icon_on=""

wifi_status=$(nmcli -t -f WIFI general)
connected_ssid=$(nmcli -t -f NAME,TYPE connection show --active | awk -F: '$2=="802-11-wireless" {print $1; exit}')
signal_strength=$(nmcli -t -f IN-USE,SIGNAL dev wifi | awk -F: '$1=="*" {print $2; exit}')

if [[ "$wifi_status" == "enabled" && -n "$connected_ssid" ]]; then
    if [[ -n "$signal_strength" ]]; then
        echo "%{F$color_on}$icon_on $connected_ssid ($signal_strength%)%{F-}"
    else
        echo "%{F$color_on}$icon_on $connected_ssid%{F-}"
    fi
else
    echo "%{F$color_off}$icon_off No Wi-Fi%{F-}"
fi
