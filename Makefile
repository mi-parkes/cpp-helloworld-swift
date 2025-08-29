.ONESHELL:
SHELL           =/bin/bash
MAKEFLAGS       += $(if $(VERBOSE),,--no-print-directory)
MINMAKEVERSION  =3.82
$(if $(findstring $(MINMAKEVERSION),$(firstword $(sort $(MINMAKEVERSION) $(MAKE_VERSION)))),,$(error The Makefile requires minimal GNU make version:$(MINMAKEVERSION) and you are using:$(MAKE_VERSION)))

$(MAKE_VERBOSE).SILENT:
	echo NothingAtAll

TARGET=arm64-apple-macosx15.0
TARGET=x86_64-apple-macosx15.0

build:
	swift package clean
	swift build --triple $(TARGET) $(if $(VERBOSE),-v,)
