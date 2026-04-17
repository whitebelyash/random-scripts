#!/bin/bash
check_root() {
	if [ "$EUID" -ne 0 ]; then
		if [ -f $(which pkexec) ]; then
			pkexec $0 $@
			exit 0
		else
			echo "Please run as root"
			exit 0
		fi
	else
		return
	fi
}

print_help() {
	echo "Usage: $0 [block_device]"
	exit 0
}

args_handle(){
	if [ -z $1 ]; then
		print_help
	fi
}
run() {
	if [ -d /sys/block/$1 ]; then
		echo "Syncing disks... 2s"
		sync
		sleep 2 # anti race condition
		echo "Removing dev $1"
		echo 1 > /sys/block/$1/device/delete
	else
		echo "No such device: $1"
		exit 0
	fi
}

args_handle $@
check_root $@
run $@




