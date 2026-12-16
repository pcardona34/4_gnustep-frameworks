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
### Install DBusKit
################################

################################
### VARS
SPIN='/-\|'
FIND="YES"
SCRIPTS=../../../SCRIPTS
DEBUG=${DEBUG:-NO}
LIBS=$(gnustep-config --variable=GNUSTEP_LOCAL_LIBRARIES)
### A patch must be applied (thanks to Yavor Doganov, Debian GNUstep maintainer)
PATCH=no-gc-macros.patch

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

pushd . >/dev/null
remove_ifx_fw "${ITEM_NAME}"
popd >/dev/null
stop

sleep 2
clear
STR="Building and installing ${ITEM_NAME}"
subtitulo

pushd . >/dev/null
cd build/${REPO} || exit 1
chmod +x configure
if [ -f ${LIBS}/libobjc2.so ];then
	printf "Building with CLANG and Modern Objective C...\n"
	printf "Configuring...\n"
	./configure &>>$LOG &
	PID=$!
	spinner
	ok "\rDone"
else
	printf "Building with GCC and Legacy Objective C...\n"
	printf "Configuring...\n"
	./configure --disable-libclang &>>$LOG &
	PID=$!
	spinner
	ok "\rDone"
	
	printf "Patching DKNotificationCenter...\n"
	cp ../../PATCH/$PATCH ./Source/
	cd Source
	patch --forward -u DKNotificationCenter.m --input=no-gc-macros.patch
	cd ..
	ok "Done"
fi
popd >/dev/null
stop

pushd .  >/dev/null
cd build/${REPO} || exit 1
### Building
printf "Building\n"
DEBUG=YES
make nonstrict=yes &>>$LOG &
PID=$!
spinner
ok "\rDone"

### Installing
printf "Installing\n"
if [ "$DEBUG" == "YES" ];then
   sudo LD_LIBRARY_PATH="$LD_LIBRARY_PATH" PATH="$PATH" -E make messages=yes ${INSTALL_ARGS} install
    ok "Done"
else
    sudo LD_LIBRARY_PATH="$LD_LIBRARY_PATH" PATH="$PATH" -E make messages=yes ${INSTALL_ARGS} install &>>$LOG &
    PID=$!
    spinner
    ok "\rDone"
fi
popd >/dev/null
stop

if [ -f ${LIBS}/libDBusKit.so ];then
	sudo ldconfig
	info "The Framework DBusKit was successfully installed."
else
	alert "Please check the installation of DBusKit!"
fi
sleep 3

info "All was done for ${ITEM_NAME}."
sleep 2
stop
