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
### Install StepTalk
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
FWNAME="${ITEM_NAME}"
_build_FW || exit 1
popd >/dev/null
sudo ldconfig
sleep 3

STR="Installing StShell";subtitulo
pushd . >/dev/null
cd build/${REPO}/Examples/Shell || exit 1
printf "Building...\n"
make &>>$LOG &
PID=$!
spinner
ok "\rDone"

printf "Installing...\n"
sudo -E make install &>>$LOG &
PID=$!
spinner
ok "\rDone"
popd >/dev/null
stop

printf "Checking...\n"
TOOLS_PATH=$(gnustep-config --variable=GNUSTEP_LOCAL_TOOLS)
if [ -f ${TOOLS_PATH}/stshell ];then
	info "The tool stshell has been found."
else
	alert "The tool stshell was not found."
	exit 1
fi

info "All was done for ${ITEM_NAME}."
sleep 2
stop
