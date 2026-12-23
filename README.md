# NexBrowse

A tiny standalone web browser for Apple Watch, built with SwiftUI.
Search Google or open a URL right from your wrist, over the watch's own LTE or Wi-Fi.

## Features
- Watch-only app, no iPhone app needed
- Type a question and go straight to Google results
- Open URLs directly
- Recent searches, with a Clear button

## How it works
watchOS gives third-party apps no full web view, so NexBrowse shows pages
using `ASWebAuthenticationSession`.

## Limitations
- Not a full browser: no tabs, bookmarks or downloads
- Logins and cookies are not saved
- Google may ask for a captcha often
- Heavy websites can be slow or break

## Install
1. Open `NexBrowse.xcodeproj` in Xcode
2. In Signing & Capabilities, pick your team and set your own Bundle Identifier
3. Select your Apple Watch and press Cmd+R

Tested on Apple Watch Series 7 (watchOS 26.6).
With a free Apple ID, reinstall about every 7 days.
