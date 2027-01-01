TARGET := iphone:clang:latest:15.0
ARCHS = arm64 arm64e
THEOS_PACKAGE_SCHEME = rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = RelayRace

RelayRace_FILES = Tweak.x
RelayRace_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk

after-stage::
	ldid -S -Icom.shalamand3r.relayrace $(THEOS_STAGING_DIR)/Library/MobileSubstrate/DynamicLibraries/RelayRace.dylib
	# do not depend on the checkout's umask: the daemon must be able to read both
	chmod 755 $(THEOS_STAGING_DIR)/Library/MobileSubstrate/DynamicLibraries/RelayRace.dylib
	chmod 644 $(THEOS_STAGING_DIR)/Library/MobileSubstrate/DynamicLibraries/RelayRace.plist
