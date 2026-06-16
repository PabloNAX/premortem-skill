# VHS tape for the premortem skill demo GIF.
# Render with:  vhs demo/premortem.tape   (run from the repo root)
# Requires: vhs, ttyd, ffmpeg.

Output assets/demo.gif

Set Shell "bash"
Set FontSize 17
Set Width 1080
Set Height 720
Set Padding 22
Set Theme "Catppuccin Mocha"
Set WindowBar Colorful
Set TypingSpeed 0ms

Hide
Type "bash demo/premortem-demo.sh"
Enter
Sleep 350ms
Show

Sleep 20s
