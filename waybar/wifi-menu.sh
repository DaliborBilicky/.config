#!/usr/bin/env bash
wifi_list=$(nmcli --fields "SECURITY,SSID" device wifi list | sed 1d | sed 's/  */ /g' | sed -E "s/WPA*.?\S/ /g" | sed "s/^--/ /g" | sed "s/  //g" | sed "/--/d" | sort -u)

chosen_network=$(echo -e "$wifi_list" | rofi -dmenu -i -p "Wi-Fi: ")
[ -z "$chosen_network" ] && exit

chosen_id=$(echo "${chosen_network:3}" | xargs)

if [ -n "$chosen_id" ]; then
    if nmcli connection show "$chosen_id" > /dev/null 2>&1; then
        nmcli connection up "$chosen_id"
    else
        wifi_password=$(rofi -dmenu -password -p "Password $chosen_id: ")
        if [ -n "$wifi_password" ]; then
            nmcli device wifi connect "$chosen_id" password "$wifi_password"
        else
            nmcli device wifi connect "$chosen_id"
        fi
    fi
fi
