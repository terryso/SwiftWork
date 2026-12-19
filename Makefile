.PHONY: build test

SCHEME := SwiftWork
DEST := platform=macOS

build:
	xcodebuild -scheme $(SCHEME) -destination '$(DEST)' -skipMacroValidation build

test:
	xcodebuild -scheme $(SCHEME) -destination '$(DEST)' -skipMacroValidation -only-testing:SwiftWorkTests test
