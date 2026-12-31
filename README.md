# EdgeSlide

Slide the edges of your MacBook trackpad: left = brightness, right = volume.
Menu-bar only. No network access, no updater, no dependencies (~800 lines of Swift).

## Build & install (macOS 13+, Apple Silicon or Intel)
    xcode-select --install        # once, if you have no Swift toolchain
    ./build.sh install            # builds, ad-hoc signs, copies to /Applications
    open /Applications/EdgeSlide.app

Then allow it in System Settings → Privacy & Security → Accessibility
(only needed for the media keys; sliding works without it).

## Gestures
- Slide up/down on the left or right edge  -> brightness / volume
- Hold Shift+Option while sliding          -> fine (quarter) steps
- Double-tap top-right corner              -> mute / unmute
- Swipe left/right along the bottom edge   -> next / previous track
- Double-tap bottom edge                   -> play/pause (off by default)
- Two or more fingers                      -> ignored; macOS handles them

Every option (swap sides, edge width, sensitivity, cursor freeze, haptics,
bottom-quarter-only, flip vertical, open at login...) is in the menu-bar menu.

## Notes
- Uses Apple's private MultitouchSupport and DisplayServices frameworks
  (feature-detected; the app does nothing instead of crashing if they vanish).
- If sliding up lowers the level, enable Edges -> Flip vertical edges.
- Rebuilding changes the ad-hoc signature, so macOS may ask for Accessibility again.
