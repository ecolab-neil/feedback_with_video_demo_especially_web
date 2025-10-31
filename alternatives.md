# Screen Recording Alternatives for Flutter Web

This document compares the main options for implementing screen recording in a Flutter web application.

## Comparison Table

| Feature | flutter_screen_recording | screen_recorder | MediaRecorder API |
|---------|-------------------------|-----------------|-------------------|
| **Web Support** | ⚠️ Claimed but unreliable | ✅ Yes | ✅ Native support |
| **Output Format** | Video (platform-dependent) | Animated GIF | Video (WebM/MP4) |
| **Audio Support** | ✅ Yes | ❌ No | ✅ Yes |
| **Records** | Full screen/system | Flutter widgets only | Full screen/system |
| **File Size** | Medium | ❌ Large (GIF) | ✅ Small (compressed) |
| **Maintenance** | ⚠️ Limited (170 stars) | ⚠️ Active but small | ✅ Native browser |
| **Reliability** | ⚠️ Web issues reported | ✅ Good for widgets | ✅ Excellent |
| **Setup Complexity** | Medium | Low | Medium |

---

## 1. flutter_screen_recording (Current Implementation)

**Status:** ⚠️ Limited web support, primarily designed for mobile platforms

### Overview
A Flutter package that wraps native screen recording APIs for Android, iOS, and claims web support.

### Pros:
- ✅ Cross-platform API (Android, iOS, web)
- ✅ Audio recording support
- ✅ Records actual screen/system content
- ✅ Simple API

### Cons:
- ⚠️ **Web reliability issues**: Many users report web implementation is incomplete or buggy
- ⚠️ **Limited maintenance**: 170 stars, 21 open issues, last updated varies
- ⚠️ **Platform-specific code**: Web implementation may not be as mature as mobile versions
- ⚠️ **File format uncertainty**: May vary by platform (unpredictable on web)

### Maintenance Status:
- GitHub: https://github.com/Isvisoft/flutter_screen_recording
- Recent activity: Limited
- Community size: Small-medium (170 stars)
- Issues: 21 open issues, web-specific bugs reported

### File Size:
- Variable depending on platform implementation
- Typically compressed video format (reasonable file size)

### Reliability:
- ⚠️ **Web**: Unreliable based on user reports and issue tracker
- ✅ **Mobile**: Generally works well for Android/iOS

### Best For:
- Cross-platform apps where web is secondary
- Quick prototyping on mobile platforms
- Projects willing to accept web limitations

---

## 2. screen_recorder Package

**Status:** ✅ Works well but limited to Flutter widget tree

### Overview
Pure Dart implementation that records Flutter widgets and exports as animated GIF.

### Pros:
- ✅ **Pure Dart**: No native dependencies, no platform-specific code
- ✅ **Reliable**: Works consistently across all platforms including web
- ✅ **Simple**: Easy to implement and integrate
- ✅ **Active maintenance**: Regular updates on pub.dev

### Cons:
- ❌ **GIF format limitations**:
  - Large file sizes (no compression like video codecs)
  - Limited color palette (256 colors max)
  - No audio support
  - Not suitable for long recordings
- ⚠️ **Widget-only recording**: Only captures Flutter widget tree, misses:
  - Browser UI elements (address bar, bookmarks, extensions)
  - System notifications/overlays
  - Native browser dialogs/alerts
  - Other browser tabs or windows
  - Desktop environment (taskbar, other apps)
- ⚠️ **Performance**: Can be CPU-intensive for complex UIs

### Maintenance Status:
- Pub.dev: Active package with recent updates
- Maintenance: Regular updates, good community support
- GitHub activity: Active development

### File Size:
- ❌ **Large**: GIFs are uncompressed frame sequences
- Example: 30 seconds @ 30fps = ~900 frames
- Typical size: 10-50MB for short recordings, can easily exceed 100MB for longer sessions
- No compression like H.264/VP8 in video formats

### Reliability:
- ✅ **Excellent**: Pure Dart means consistent behavior
- ✅ Works identically on all platforms
- ✅ No browser compatibility issues

### What You Miss with Widget-Only Recording:

If you wrap your app in `MaterialApp` and record only Flutter widgets, you capture:
- ✅ All Flutter UI elements and widgets
- ✅ Animations and transitions
- ✅ User interactions within the app
- ✅ Flutter dialogs and modals

But you **miss**:
- ❌ Browser chrome (address bar, bookmarks bar, developer tools)
- ❌ Browser extensions or overlays
- ❌ System notifications that appear over the browser
- ❌ Native browser dialogs (file picker, permission prompts)
- ❌ Other browser tabs or windows visible in the viewport
- ❌ Desktop environment (if user has multiple monitors or windows)
- ❌ Operating system UI elements

### Is GIF Format Good or Bad?

**Bad for:**
- Long recordings (>30 seconds) → huge file sizes
- Professional recordings → no audio, limited quality
- Sharing/storage → file size limitations
- Editing → GIFs are difficult to edit compared to video

**Good for:**
- Short demos (<15 seconds)
- Quick bug reports showing UI interactions
- Embedding in documentation
- No audio needed

### Best For:
- Recording Flutter widget interactions for demos
- Bug reports showing UI issues
- Short animations or tutorials
- When you only care about the Flutter UI, not the browser/system

---

## 3. MediaRecorder API (Recommended for Web)

**Status:** ✅ Native browser API, industry standard

### Overview
The native browser MediaRecorder API provides direct access to screen recording capabilities through `getDisplayMedia()`.

### Pros:
- ✅ **Native browser support**: Built into all modern browsers
- ✅ **Full screen recording**: Captures entire screen/system, not just Flutter
- ✅ **Audio support**: Can record system audio or microphone
- ✅ **Video format**: Modern codecs (VP8, VP9, H.264) with compression
- ✅ **Small file sizes**: Efficient video compression
- ✅ **High reliability**: Native browser implementation, no third-party dependencies
- ✅ **Future-proof**: Standard web API, maintained by browser vendors
- ✅ **User control**: Native browser permission dialogs

### Cons:
- ⚠️ **Web-only**: Requires platform-specific implementation for mobile/desktop
- ⚠️ **Setup complexity**: Need to work with `dart:html` or `dart:js`
- ⚠️ **Codec support varies**: Different browsers support different codecs

### Maintenance Status:
- ✅ **Excellent**: Maintained by browser vendors (Chrome, Firefox, Safari teams)
- ✅ Standard W3C specification
- ✅ No dependency on third-party packages
- ✅ Regular updates with browser updates

### File Size:
- ✅ **Small**: Modern video codecs provide excellent compression
- Typical: 1-5MB per minute of 1080p recording
- Much smaller than GIF: ~95% size reduction for equivalent content
- Configurable bitrate for quality vs. size tradeoffs

### Reliability:
- ✅ **Excellent**: Native browser implementation
- ✅ Well-tested across millions of users
- ✅ Consistent behavior across browsers (with minor codec differences)
- ✅ Handles errors gracefully with native browser error handling

### Codec Support:
- **Chrome/Edge**: VP8, VP9, H.264
- **Firefox**: VP8, VP9
- **Safari**: H.264 (WebM support varies)

### Best For:
- Production web applications
- Professional recordings with audio
- Long-duration recordings
- Sharing and storage efficiency
- When you need full screen/system capture

---

## Detailed Comparison

### Maintenance & Longevity

**flutter_screen_recording:**
- Community-maintained package
- Limited resources (small team)
- Web support may lag behind mobile
- Risk of abandonment if maintainer loses interest

**screen_recorder:**
- Active maintenance, but depends on package author
- Pure Dart means easier to fork/maintain yourself
- Less risk since it's simpler codebase

**MediaRecorder API:**
- Maintained by browser vendors (Google, Mozilla, Apple)
- Standard specification ensures long-term support
- Zero dependency risk

### Reliability Score

1. **MediaRecorder API**: 10/10 - Native, battle-tested
2. **screen_recorder**: 9/10 - Simple, pure Dart, very reliable
3. **flutter_screen_recording**: 6/10 - Good on mobile, unreliable on web

### File Size Comparison (Example: 30 seconds @ 30fps, 1080p)

1. **screen_recorder (GIF)**: ~25-50MB (uncompressed frames)
2. **flutter_screen_recording**: ~3-8MB (depends on implementation)
3. **MediaRecorder API**: ~1-3MB (efficient video compression)

### What Gets Recorded

**Full screen (flutter_screen_recording, MediaRecorder API):**
- ✅ Entire browser window
- ✅ All browser UI elements
- ✅ System notifications
- ✅ Everything visible on screen

**Widget-only (screen_recorder):**
- ✅ Only Flutter widget tree
- ❌ No browser chrome
- ❌ No system UI
- ❌ No other windows/tabs

---

## Current Implementation: Real-World Testing Notes

**Implementation:** flutter_screen_recording package

### Manual Testing Results

> **Note from Neil's Testing:**
> 
> Initial testing with localhost showed excellent results:
> - ✅ First test (with audio): Success - Recording worked smoothly
> - ✅ Second test (without audio): Success - Recording worked smoothly
> - ✅ Both tests completed without errors on localhost
> - ✅ Modal interface (start/stop from app bar) functioned as expected
> - ✅ Navigation during recording worked correctly
> 
> **Testing Environment:**
> - Platform: Web (localhost03)
> - Browser: [TBD]
> - Date: [Date of testing]

### Current Implementation Strengths

Based on initial testing:
- ✅ **Simple integration**: Already implemented and working
- ✅ **Functional on localhost**: Both audio and no-audio modes working
- ✅ **Good UX**: Modal interface makes it easy to start/stop recording
- ✅ **Persistent recording**: Continues across page navigation
- ✅ **Cross-platform ready**: Same codebase works for mobile if needed

### Current Implementation Limitations

- ⚠️ **Limited production testing**: Only tested on localhost, not deployed
- ⚠️ **Community reports**: Other users report web reliability issues
- ⚠️ **Maintenance concerns**: Package may not be actively maintained
- ⚠️ **Unknown production behavior**: May behave differently when deployed

### Comparison: Current vs Alternatives

#### Current (flutter_screen_recording) vs MediaRecorder API

| Aspect | Current | MediaRecorder API |
|--------|---------|-------------------|
| **Current Status** | ✅ Working on localhost | ✅ Battle-tested in production |
| **Production Proven** | ❓ Unknown | ✅ Yes, used by many apps |
| **File Size** | ~3-8MB for 30s | ~1-3MB for 30s (smaller) |
| **Code Maintenance** | Third-party package | Native browser API |
| **Long-term Support** | ⚠️ Depends on maintainer | ✅ Guaranteed by browser vendors |
| **Migration Effort** | Already done | Requires re-implementation |

#### Current (flutter_screen_recording) vs screen_recorder

| Aspect | Current | screen_recorder |
|--------|---------|-----------------|
| **What's Recorded** | Full screen/system | Widgets only |
| **Audio Support** | ✅ Yes | ❌ No |
| **Output Format** | Video | GIF |
| **File Size** | ~3-8MB | ~25-50MB (much larger) |
| **Reliability** | ✅ Working on localhost | ✅ Very reliable |

### Decision Point

**If current implementation continues to work well:**
- ✅ Keep using it - no need to change working code
- ✅ Monitor for issues in production
- ✅ Have MediaRecorder API as fallback plan

**Consider migrating if:**
- ⚠️ Issues arise in production environment
- ⚠️ File sizes become a concern
- ⚠️ Package maintenance stops
- ⚠️ Need better compression/quality control

---

## Recommendation

### For Web-Only Applications:
**If current implementation works in production:** Keep using `flutter_screen_recording` - it's already implemented and working on localhost.

**If issues arise:** Migrate to **MediaRecorder API** - Best reliability, smallest files, full feature set.

### For Cross-Platform (Web + Mobile):
**Hybrid approach:**
- Web: Continue with current implementation or migrate to MediaRecorder API if needed
- Mobile: Use flutter_screen_recording (works well on mobile)
- Implement platform detection and route accordingly

### For Widget-Only Recording:
**Use screen_recorder** - If you only need to record Flutter UI interactions and don't need audio or full-screen capture.

---

## Migration Path

If moving from `flutter_screen_recording` to MediaRecorder API:

1. Implement MediaRecorder wrapper for web
2. Use platform detection: `if (kIsWeb) use MediaRecorder else use flutter_screen_recording`
3. Keep the same service interface for consistency
4. Gradually migrate as you test and validate

This gives you the best of both worlds: reliable web recording and cross-platform mobile support.
