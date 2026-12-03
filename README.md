<img src="icon.png" width="96" alt="Mirror Cam icon">

# Mirror Cam

A clean, simple camera app with mirroring, video recording and photos.

## Use it

**Online, or installed as an app (recommended):** open https://yashhz.github.io/bettercamera in Edge or Chrome and allow camera access. To install it, click the install icon in the address bar or Settings → Install in the app. You get its own window, a Start menu and taskbar icon, offline use, and automatic updates. Nothing to download, so Windows has nothing to warn about. On Android use Install app, on iPhone use Share → Add to Home Screen.

**Windows installer (optional):** download `Mirror Cam for Windows.zip`, extract it, and run `Install.bat`. It is a short plain-text script you can read in Notepad first: it copies the app into `%LOCALAPPDATA%\MirrorCam` and makes Desktop and Start menu shortcuts that open it in Edge in its own window, using a separate browser profile so your normal browser is untouched. Being an unsigned download, Windows may still ask "Do you want to run this file?". Run `Uninstall.bat` from `%LOCALAPPDATA%\MirrorCam` to remove it.

## Features

Mirror preview, with the saved file unmirrored by default (the way others see you) or mirrored if you switch it on. Pick from any camera and microphone, with a live mic level. Video and photo modes. Aspect ratios Full, 16:9, 4:3, 1:1, 4:5 and 9:16. Gridlines, zoom up to 3x, nine filters with exposure and contrast, a 3, 5 or 10 second self timer, 720p to 4K at 24, 30 or 60 fps, a save folder it remembers, and a video quality setting (Best, Balanced, Small) with an optional HEVC mode for about 40% smaller files on laptops that support it.

A plain recording goes straight from the camera to the hardware video encoder with no extra work. Crops, zoom, filters and saved mirroring run in a single GPU pass that matches the preview. The camera switches off when the window is minimised and you are not recording, to save battery.

Shortcuts: Space shoots, M mirrors, G grid, R ratio, + and − zoom, V and P switch mode.
