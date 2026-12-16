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
### Install HighlighterKit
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


if  [ ! -d  ${HOME}/GNUstep/Library/HKThemes ];then
        mkdir -p ${HOME}/GNUstep/Library/HKThemes
else
	pushd . >/dev/null
	cd ${HOME}/GNUstep/Library/HKThemes
	rm -fR ./*.definition
	popd >/dev/null
fi

stop

sleep 2
clear
STR="Installing ${ITEM_NAME}"
subtitulo

pushd . >/dev/null
cd build || exit 1
if [ ! -d ${REPO:0:8} ];then
	unarchive ${REPO} || exit 1
fi
cd ${REPO:0:8} || exit 1
FWNAME="${ITEM_NAME}"
for DEF in *.definition
do
	cp --recursive "${DEF}" ${HOME}/GNUstep/Library/HKThemes/
done
popd >/dev/null
stop

sudo ldconfig

info "All was done for ${ITEM_NAME}."
sleep 2
stop
