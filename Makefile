TARGET := iphone:clang:latest:14.0
ARCHS = arm64 arm64e

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = STAXWelcome
STAXWelcome_FILES = Tweak.xm
STAXWelcome_FRAMEWORKS = UIKit

include $(THEOS)/makefiles/bundle.mk
