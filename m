From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: 2026.02.04 -> 2026.02.21; python3Packages.yt-dlp-ejs: 0.4.0 -> 0.5.0
Date: Mon, 23 Feb 2026 01:42:41 +0000
Message-ID: <492908.c3942123576@nixpkgs.nixlore.dev>
In-Reply-To: <492908@nixpkgs.nixlore.dev>
References: <492908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492908#issuecomment-3942123576
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492908`
Commit: [`483b6c4346048ac869ac0c5058efa7cc1650c6ed`](https://github.com/NixOS/nixpkgs/commit/483b6c4346048ac869ac0c5058efa7cc1650c6ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/483b6c4346048ac869ac0c5058efa7cc1650c6ed..pull/492908/head))
Merge: [`a3dc7439bd830417521af7d009f52d76bc9fe71a`](https://github.com/NixOS/nixpkgs/commit/a3dc7439bd830417521af7d009f52d76bc9fe71a)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/22287347785

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- clipgrab
- stremio

  :x: 2 packages failed to build:

- castero
- castero.dist

  :white_check_mark: 158 packages built:

- adl
- ani-cli
- anime-downloader
- anime-downloader.dist
- auto-editor
- bilibili-tui
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- botamusique
- catt
- catt.dist
- celluloid
- cine
- clapper
- clapper-enhancers
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- delfin
- dmlive
- dra-cla
- feishin
- ff2mpv
- ff2mpv-go
- gallery-dl
- gallery-dl.dist
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- haruna
- hydrus
- hydrus.doc
- hypnotix
- invidtui
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- kdePackages.audiotube.debug
- kdePackages.audiotube.dev
- kdePackages.audiotube.devtools
- kdePackages.kalarm
- kdePackages.kalarm.debug
- kdePackages.kalarm.dev
- kdePackages.kalarm.devtools
- kdePackages.plasmatube
- kdePackages.plasmatube.debug
- kdePackages.plasmatube.dev
- kdePackages.plasmatube.devtools
- kikoplay
- klipperscreen
- kodiPackages.sendtokodi
- linux-wallpaperengine
- liquidsoap
- lollypop
- memento
- minitube
- mkchromecast
- mkchromecast.dist
- monophony
- monophony.dist
- moodle-dl
- moodle-dl.dist
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mov-cli
- mov-cli.dist
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- parabolic
- parrot
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipe-viewer.devdoc
- pipeline
- plex-mpv-shim
- plex-mpv-shim.dist
- previewqt
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.yark
- python313Packages.yark.dist
- yt-dlp (python313Packages.yt-dlp)
- python313Packages.yt-dlp-ejs
- python313Packages.yt-dlp-ejs.dist
- yt-dlp-light (python313Packages.yt-dlp-light)
- yt-dlp-light.dist (python313Packages.yt-dlp-light.dist)
- yt-dlp.dist (python313Packages.yt-dlp.dist)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.bgutil-ytdlp-pot-provider.dist
- python314Packages.mpv
- python314Packages.mpv.dist
- python314Packages.tubeup
- python314Packages.tubeup.dist
- python314Packages.yark
- python314Packages.yark.dist
- python314Packages.yt-dlp
- python314Packages.yt-dlp-ejs
- python314Packages.yt-dlp-ejs.dist
- python314Packages.yt-dlp-light
- python314Packages.yt-dlp-light.dist
- python314Packages.yt-dlp.dist
- qimgv
- qtgreet
- radiance-vj
- radio-cli
- radioboat
- sharedown
- shira
- shira.dist
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- somafm-cli
- spotdl
- spotdl.dist
- subtitleedit
- svp
- switchfin
- szurubooru.server
- szurubooru.server.dist
- tartube-yt-dlp
- tartube-yt-dlp.dist
- tests.home-assistant-component-tests.media_extractor
- tomato-c
- tuba
- varia
- vidcutter
- vidcutter.dist
- video-downloader
- wtwitch
- yewtube
- yewtube.dist
- youtube-tui
- ytcc
- ytcc.dist
- ytdl-sub
- ytdl-sub.dist
- ytdownloader
- ytfzf
- ytmdl
- ytmdl.dist
- ytui-music

---

Error logs: `x86_64-linux`

castero
<pre>Thread 0x00007ffff333d6c0 (most recent call first):
  File &quot;/nix/store/mdrvf9hd4cf38xq7l484xd6p15b91sm8-python3.13-gevent-25.5.1/lib/python3.13/site-packages/gevent/_threading.py&quot;, line 36 in acquire_with_timeout
  File &quot;/nix/store/mdrvf9hd4cf38xq7l484xd6p15b91sm8-python3.13-gevent-25.5.1/lib/python3.13/site-packages/gevent/_threading.py&quot;, line 86 in wait
  File &quot;/nix/store/mdrvf9hd4cf38xq7l484xd6p15b91sm8-python3.13-gevent-25.5.1/lib/python3.13/site-packages/gevent/_threading.py&quot;, line 207 in get
  File &quot;/nix/store/mdrvf9hd4cf38xq7l484xd6p15b91sm8-python3.13-gevent-25.5.1/lib/python3.13/site-packages/gevent/threadpool.py&quot;, line 195 in run

Thread 0x00007ffff7eba780 (most recent call first):
  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/configparser.py&quot;, line 587 in _strip_full
  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/configparser.py&quot;, line 568 in clean
  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/functools.py&quot;, line 1025 in __get__
  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/configparser.py&quot;, line 1061 in _read_inner
  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/configparser.py&quot;, line 1052 in _read
  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/configparser.py&quot;, line 737 in read
  File &quot;/build/source/castero/config.py&quot;, line 58 in load
  File &quot;/build/source/castero/config.py&quot;, line 43 in __init__
  File &quot;__init__&quot;, line ??? in __init__
  &lt;invalid frame&gt;

Extension modules: greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_cqueue, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, gevent._gevent_c_semaphore, gevent._gevent_c_imap, lxml._elementpath, lxml.etree (total: 19)
/nix/store/zai16nq3b9wphaz278l3kavw81gvf9m2-pytest-check-hook/nix-support/setup-hook: line 23:   315 Segmentation fault         (core dumped) /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- clipgrab
- stremio

  :white_check_mark: 158 packages built:

- adl
- ani-cli
- anime-downloader
- anime-downloader.dist
- auto-editor
- bilibili-tui
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- botamusique
- castero
- castero.dist
- catt
- catt.dist
- celluloid
- cine
- clapper
- clapper-enhancers
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- delfin
- dmlive
- dra-cla
- feishin
- ff2mpv
- ff2mpv-go
- gallery-dl
- gallery-dl.dist
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- haruna
- hydrus
- hydrus.doc
- hypnotix
- invidtui
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- kdePackages.audiotube.debug
- kdePackages.audiotube.dev
- kdePackages.audiotube.devtools
- kdePackages.kalarm
- kdePackages.kalarm.debug
- kdePackages.kalarm.dev
- kdePackages.kalarm.devtools
- kdePackages.plasmatube
- kdePackages.plasmatube.debug
- kdePackages.plasmatube.dev
- kdePackages.plasmatube.devtools
- kikoplay
- klipperscreen
- kodiPackages.sendtokodi
- liquidsoap
- lollypop
- memento
- minitube
- mkchromecast
- mkchromecast.dist
- monophony
- monophony.dist
- moodle-dl
- moodle-dl.dist
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mov-cli
- mov-cli.dist
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- parabolic
- parrot
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipe-viewer.devdoc
- pipeline
- plex-mpv-shim
- plex-mpv-shim.dist
- previewqt
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.yark
- python313Packages.yark.dist
- yt-dlp (python313Packages.yt-dlp)
- python313Packages.yt-dlp-ejs
- python313Packages.yt-dlp-ejs.dist
- yt-dlp-light (python313Packages.yt-dlp-light)
- yt-dlp-light.dist (python313Packages.yt-dlp-light.dist)
- yt-dlp.dist (python313Packages.yt-dlp.dist)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.bgutil-ytdlp-pot-provider.dist
- python314Packages.mpv
- python314Packages.mpv.dist
- python314Packages.tubeup
- python314Packages.tubeup.dist
- python314Packages.yark
- python314Packages.yark.dist
- python314Packages.yt-dlp
- python314Packages.yt-dlp-ejs
- python314Packages.yt-dlp-ejs.dist
- python314Packages.yt-dlp-light
- python314Packages.yt-dlp-light.dist
- python314Packages.yt-dlp.dist
- qimgv
- qtgreet
- radiance-vj
- radio-cli
- radioboat
- sharedown
- shira
- shira.dist
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- somafm-cli
- spotdl
- spotdl.dist
- subtitleedit
- switchfin
- szurubooru.server
- szurubooru.server.dist
- tartube-yt-dlp
- tartube-yt-dlp.dist
- tests.home-assistant-component-tests.media_extractor
- tomato-c
- tuba
- varia
- vidcutter
- vidcutter.dist
- video-downloader
- wtwitch
- yewtube
- yewtube.dist
- youtube-tui
- ytcc
- ytcc.dist
- ytdl-sub
- ytdl-sub.dist
- ytdownloader
- ytfzf
- ytmdl
- ytmdl.dist
- ytui-music

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- gpodder
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- pinchflat
- switchfin

  :white_check_mark: 94 packages built:

- ani-cli
- auto-editor
- bilibili-tui
- botamusique
- catt
- catt.dist
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- dmlive
- dra-cla
- feishin
- ff2mpv
- ff2mpv-go
- gallery-dl
- gallery-dl.dist
- gonic
- gophertube
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- hydrus
- hydrus.doc
- invidtui
- jellyfin-tui
- jellytui
- kodiPackages.sendtokodi
- mkchromecast
- mkchromecast.dist
- moodle-dl
- moodle-dl.dist
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mov-cli
- mov-cli.dist
- mpv
- mpvScripts.mpv-playlistmanager
- parrot
- persepolis
- pipe-viewer
- pipe-viewer.devdoc
- previewqt
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.yark
- python313Packages.yark.dist
- yt-dlp (python313Packages.yt-dlp)
- python313Packages.yt-dlp-ejs
- python313Packages.yt-dlp-ejs.dist
- yt-dlp-light (python313Packages.yt-dlp-light)
- yt-dlp-light.dist (python313Packages.yt-dlp-light.dist)
- yt-dlp.dist (python313Packages.yt-dlp.dist)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.bgutil-ytdlp-pot-provider.dist
- python314Packages.mpv
- python314Packages.mpv.dist
- python314Packages.tubeup
- python314Packages.tubeup.dist
- python314Packages.yark
- python314Packages.yark.dist
- python314Packages.yt-dlp
- python314Packages.yt-dlp-ejs
- python314Packages.yt-dlp-ejs.dist
- python314Packages.yt-dlp-light
- python314Packages.yt-dlp-light.dist
- python314Packages.yt-dlp.dist
- radio-cli
- shira
- shira.dist
- somafm-cli
- spotdl
- spotdl.dist
- subtitleedit
- szurubooru.server
- szurubooru.server.dist
- tomato-c
- video-downloader
- wtwitch
- yewtube
- yewtube.dist
- youtube-tui
- ytcc
- ytcc.dist
- ytdl-sub
- ytdl-sub.dist
- ytdownloader
- ytfzf
- ytmdl
- ytmdl.dist
- ytui-music

---

Error logs: `aarch64-darwin`

gpodder
<pre>
                    if sys.platform == &quot;darwin&quot; and port == 5000:
                        print(
                            &quot;On macOS, try searching for and disabling&quot;
                            &quot; &#x27;AirPlay Receiver&#x27; in System Settings.&quot;,
                            file=sys.stderr,
                        )

&gt;               sys.exit(1)
E               SystemExit: 1

/nix/store/0i6wz9c788hkvgxy77qmcaf62imdajv5-python3.13-werkzeug-3.1.4/lib/python3.13/site-packages/werkzeug/serving.py:782: SystemExit
---------------------------- Captured stderr setup -----------------------------
Operation not permitted
=========================== short test summary info ============================
ERROR tests/test_feedcore.py::test_easy - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect_loop - SystemExit: 1
ERROR tests/test_feedcore.py::test_temporary_error_retry - SystemExit: 1
============================== 4 errors in 1.68s ===============================</pre>

switchfin
<pre>[ 93%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/player_setting.cpp.o
[ 93%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/presenter.cpp.o
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recycling_grid.cpp.o
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recyling_video.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/search_list.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/selector_cell.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/svg_image.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/text_box.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_card.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_profile.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_progress_slider.cpp.o
[ 99%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_source.cpp.o
[ 99%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_view.cpp.o
Copying OS X content Switchfin.app/Contents/Resources/app.icns
[100%] Linking CXX executable Switchfin.app/Contents/MacOS/Switchfin
ld: library not found for -lstdc++fs
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/Switchfin.dir/build.make:1187: Switchfin.app/Contents/MacOS/Switchfin] Error 1
make[1]: *** [CMakeFiles/Makefile2:238: CMakeFiles/Switchfin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
