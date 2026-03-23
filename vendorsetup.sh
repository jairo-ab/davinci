#
#	This file is part of the OrangeFox Recovery Project
# 	Copyright (C) 2019-2020 The OrangeFox Recovery Project
#	
#	OrangeFox is free software: you can redistribute it and/or modify
#	it under the terms of the GNU General Public License as published by
#	the Free Software Foundation, either version 3 of the License, or
#	any later version.
#
#	OrangeFox is distributed in the hope that it will be useful,
#	but WITHOUT ANY WARRANTY; without even the implied warranty of
#	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#	GNU General Public License for more details.
#
# 	This software is released under GPL version 3 or any later version.
#	See <http://www.gnu.org/licenses/>.
# 	
# 	Please maintain this if you use this script or any part of it
#
FDEVICE="davinci"
export FOX_BUILD_DEVICE="davinci"

fox_get_target_device() {
	local chkdev=$(echo "$BASH_SOURCE" | grep $FDEVICE)
  if [ -n "$chkdev" ]; then
		FOX_BUILD_DEVICE="$FDEVICE"
  else
		chkdev=$(set | grep BASH_ARGV | grep $FDEVICE)
		[ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
  fi
}

if [ -z "$1" -a -z "$FOX_BUILD_DEVICE" -a -z "$FDEVICE" ]; then
   fox_get_target_device
fi

if [ "$1" = "$FDEVICE" -o "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then

	# export FOX_USE_SPECIFIC_MAGISK_ZIP=~/Magisk/Magisk-v30.7.zip

	export FOX_USE_SED_BINARY=1
	export FOX_USE_XZ_UTILS=1
	export FOX_USE_LZ4_BINARY=1
	export FOX_USE_ZSTD_BINARY=1
	export FOX_USE_DATE_BINARY=1

	# Allow missing dependencies
	export ALLOW_MISSING_DEPENDENCIES=true
   
	#Set locale to C
	export LC_ALL="C"
    
	# Arch
	export TARGET_ARCH="arm64"
    
	# Platform Info
	# export PLATFORM_VERSION="16.1.0"
	# export PLATFORM_SECURITY_PATCH="2099-12-31"
   	
	# Default Language
	export TW_DEFAULT_LANGUAGE="en"

	# Build tar support
	export FOX_USE_TAR_BINARY=1
    
	# # Build Nano editor
	export FOX_USE_NANO_EDITOR=1

	# # Use bash shell
	export FOX_USE_BASH_SHELL=1
	export FOX_ASH_IS_BASH=1

	# Screen specifications
	export OF_STATUS_INDENT_LEFT=48
	export OF_STATUS_INDENT_RIGHT=48

	export OF_ALLOW_DISABLE_NAVBAR=0
	export OF_CLOCK_POS=1

	export OF_USE_LEGACY_BATTERY_SERVICES=1

	export OF_SCREEN_H=2340
	export OF_STATUS_H=80

	# App Manager and AromaFM
	export FOX_DELETE_AROMAFM=1

	# Quick Backup Entries
	export OF_QUICK_BACKUP_LIST="/boot;/data;/system_image;/vendor_image;"

	# Use advanced security
	export OF_ADVANCED_SECURITY=1

	export OF_SPLASH_MAX_SIZE=130
else
	if [ -z "$FOX_BUILD_DEVICE" -a -z "$BASH_SOURCE" ]; then
		echo "I: This script requires bash. Not processing the $FDEVICE $(basename $0)"
	fi
fi
#
