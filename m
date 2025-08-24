From: "mhussaincov93" <mhussaincov93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: new_package request, curlew the audio converter
Date: Sun, 24 Aug 2025 14:51:41 +0000
Message-ID: <436493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436493
X-GitHub-Login: mhussaincov93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

curlew,
https://github.com/chamfay/Curlew
is a free, audio converter, merger programme.
it uses ffmpeg to perform the conversion process.
I would be very greatful if this could be added to nixos/nixpkgs.
here are the dependances listed from the readme for running curlew.
    - python >= 3.3
    - python3-gi >= 3.12
    - python3-dbus
    - gir1.2-gtk-3.0 >> 3.12
    - gir1.2-gstreamer-1.0
    - libav-tools >= 0.8 (or ffmpeg)
    - libavcodec-extra (Ubuntu/Debian)
    - xdg-utils
    - mediainfo
    - gnome-icon-theme-symbolic
and here are the deps required 
for setup.py I am not sure however if these are required.
librsvg2-bin
intltool
thank you so much for considdering my request.
I am blind and use orca the screen reader, so sorry for spelling errors.
I believe that this application will be of great use.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436493
