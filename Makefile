.PHONY: fix style audit audit-online test test-casks test-alacritty list clean

TAP := zernoshka/tap
CASKS := $(wildcard Casks/*.rb)
ALACRITTY := $(TAP)/alacritty

# Automatically fix Ruby style issues
fix:
	brew style --fix

# Check Ruby style
style:
	brew style

# Audit the entire tap
audit:
	brew audit --tap=$(TAP)

# Run online audit
audit-online:
	brew audit --online --tap=$(TAP)

# Run all cask tests
test: test-casks

test-casks:
	brew test-bot --only-casks

# Test Alacritty without the signing audit
test-alacritty:
	brew test-bot --only-casks --testing-casks="$(ALACRITTY)" --except=signing

# List available casks
list:
	@ls Casks/*.rb

# Remove Homebrew build artifacts
clean:
	rm -rf *.bottle.*
