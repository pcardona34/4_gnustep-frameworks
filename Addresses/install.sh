#!/bin/bash

####################################################
### AGNoStep Desktop Wizard
### (c) 2026 Patrick Cardona
###
### Thanks for the GNUstep Developers Community
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

################################
### Install Addresses
################################

################################
### VARS
SPIN='/-\|'
FIND="YES"
SCRIPTS=../../../SCRIPTS
DEBUG=${DEBUG:-NO}

if [ ! -d ${SCRIPTS} ];then
    echo -e "Bad path: main SCRIPTS folder was not found.\n"
    exit 1
fi

################################
### You must be superuser to install
sudo -v

### Dependencies
#################################
. ./DEPS.ini

if [ -n "${DEBS}" ];then
	install_deps "${DEBS}"
fi

stop
sleep 3;clear

### Build and Install the GNUstep Item
clear

echo -e "\nDebug status: $DEBUG"
sleep 1

STR="Purge old release";
subtitulo

for FW in Addresses AddressView
do
	pushd . >/dev/null
		remove_ifx_fw "${FW}"
	popd >/dev/null
	stop
done

sleep 2
clear
STR="Building and installing Addresses Frameworks"
subtitulo

for FW in Addresses AddressView
do
	pushd . >/dev/null
	cd build/${REPO}/Frameworks/${FW} || exit 1
	FWNAME="${FW}"
	printf "*** ${FW} ***\n"
	_build_FW || exit 1
	popd >/dev/null
	stop
	sudo ldconfig
	info "All was done for ${FW}"
done

sleep 2
stop
