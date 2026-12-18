# -*- mode: makefile-gmake -*-

# GNUSTEP_INSTALLATION_DOMAIN = SYSTEM

include $(GNUSTEP_MAKEFILES)/common.make

PACKAGE_NAME = SystemKit
FRAMEWORK_NAME = SystemKit
VERSION = 0.3
$(FRAMEWORK_NAME)_CURRENT_VERSION_NAME = 0.3
$(FRAMEWORK_NAME)_DEPLOY_WITH_CURRENT_VERSION = yes

# Abstract classes
$(FRAMEWORK_NAME)_OBJC_FILES = $(wildcard *.m)

$(FRAMEWORK_NAME)_OBJC_FILES += $(wildcard Linux/*.m)

$(FRAMEWORK_NAME)_HEADER_FILES = \
	SystemKit.h\
	OSESystemInfo.h \
	\
	OSEFileSystem.h \
	OSEFileSystemMonitor.h \
	\
	OSEDeviceManager.h \
	OSEMediaManager.h \
	OSEUDisksAdaptor.h \
	OSEUDisksDrive.h \
	OSEUDisksVolume.h

-include GNUmakefile.preamble
include $(GNUSTEP_MAKEFILES)/framework.make
include $(GNUSTEP_MAKEFILES)/aggregate.make
-include GNUmakefile.postamble
