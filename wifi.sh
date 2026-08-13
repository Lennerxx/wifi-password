#! /bin/bash

version="0.1.0"


# Check for NetworkManager and nmcli
if [ ! "$(command -v nmcli)" ];then
	echo "Some dependences missing."
	exit 1
fi


# Check that NetworkManager is running
net_runn=$(nmcli -t -f RUNNING general)

if [ "$net_runn" != "running" ];then
	echo "NetworkManager is not running."
	exit 1
fi

# Check if wifi is enable
wifi_enable=$(nmcli -t -f WIFI general)
if [ "$wifi_enable" != "enabled" ];then
	echo "Wi-fi is not enabled."
	exit 1
fi


# Check for active connections
active_conn=$(nmcli -t -f TYPE connection show --active | awk -F: '$1 == "802-11-wireless" {print $1}')

if [ "$active_conn" != "802-11-wireless" ];then
	echo "Wi-fi connection is not active."
	exit 1
fi

# Getting the wifi name
wifi_name=$(nmcli -t -f NAME,TYPE connection show --active | awk -F: '$2 == "802-11-wireless" {print $1}')

if [ "$wifi_name" ];then

	secret_output=$(nmcli -t -f 802-11-wireless-security.psk --show-secrets connection show "$wifi_name")
	status_code=$?
	
	# Check if the secrets couldn't be read
	if [ "$status_code" -ne 0 ];then
		echo "Couldn't read the secrets"
		exit 1
	fi
	
	psk_check=$(nmcli -t -f 802-11-wireless-security.psk --show-secrets connection show "$wifi_name" | awk -F: '{print $2}')
	
	if [ "$psk_check" ];then
  	    echo "$psk_check"
  	
	else
  	    echo "The network does not have a password."
  	    exit 0
	fi

else
	echo "Wi-fi connection name  could not be found."
	exit 1
fi

