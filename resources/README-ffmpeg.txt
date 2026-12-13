Embedded FFmpeg - nothing to install afterwards.

The ffmpeg.exe file (~105 MB) is NOT in the repository because GitHub rejects
files larger than 100 MB. It is only needed at BUILD time (it goes into the
final Aero.exe as an embedded resource). For end users nothing changes: the app
already comes complete, with no FFmpeg installed on the PC and no internet needed.

Automatic option (recommended):
  Run build.ps1 in the project root. If ffmpeg.exe is not in this folder,
  the script downloads the official build (Gyan essentials) by itself and
  places the file here before compiling.

Manual option:
  1. Download an official static FFmpeg build from ffmpeg.org (Download).
  2. Copy `ffmpeg.exe` into this folder: Aero\resources\ffmpeg.exe

Aero embeds this ffmpeg.exe into the final executable (IDR_FFMPEG resource) and
extracts it to %LOCALAPPDATA%\Aero Clips on first run. If you change the FFmpeg
version, also update AERO_FFMPEG_BUNDLE in resource.h so the app re-extracts
the local copy.
