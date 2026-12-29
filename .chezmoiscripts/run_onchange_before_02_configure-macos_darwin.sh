#!/bin/bash
set -euo pipefail

echo "Configuring macOS system preferences..."

echo "Configuring Dock..."
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock largesize -int 128
defaults write com.apple.dock magnification -bool true
defaults write com.apple.dock orientation -string left
defaults write com.apple.dock mru-spaces -bool false
defaults write com.apple.dock tilesize -int 54
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock launchanim -bool false
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0.4

echo "Configuring global preferences..."
defaults write "Apple Global Domain" com.apple.trackpad.scaling -float 1.5
defaults write "Apple Global Domain" AppleIconAppearanceTheme -string ClearAutomatic
defaults write "Apple Global Domain" InitialKeyRepeat -int 15
defaults write "Apple Global Domain" KeyRepeat -int 2
defaults write "Apple Global Domain" NSAutomaticCapitalizationEnabled -bool false
defaults write "Apple Global Domain" NSAutomaticDashSubstitutionEnabled -bool false
defaults write "Apple Global Domain" NSAutomaticInlinePredictionEnabled -bool false
defaults write "Apple Global Domain" NSAutomaticPeriodSubstitutionEnabled -bool false
defaults write "Apple Global Domain" NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write "Apple Global Domain" NSAutomaticSpellingCorrectionEnabled -bool false
defaults write "Apple Global Domain" WebAutomaticSpellingCorrectionEnabled -bool false

echo "Configuring Control Center..."
defaults write com.apple.controlcenter "NSStatusItem VisibleCC UserSwitcher" -bool true
defaults write com.apple.controlcenter "NSStatusItem VisibleCC com.apple.menuextra.vpn" -bool true

echo "Configuring input settings..."
defaults write com.apple.HIToolbox AppleFnUsageType -int 0
defaults write com.apple.TextInputMenuAgent "NSStatusItem VisibleCC Item-0" -bool false

echo "Disabling sleep on the power adapter..."
grep -qE '^ sleep +0$' <<< "$(pmset -g custom | sed -n '/^AC Power:/,$p')" || sudo pmset -c sleep 0

echo "Restarting affected services..."
killall Dock || true
killall SystemUIServer || true
killall ControlCenter || true
killall TextInputMenuAgent || true

echo "macOS configuration completed"
