From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gst-python: fix installCheckPhase
Date: Mon, 01 Dec 2025 20:47:07 +0000
Message-ID: <466937.c3598760378@nixpkgs.nixlore.dev>
In-Reply-To: <466937@nixpkgs.nixlore.dev>
References: <466937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466937#issuecomment-3598760378
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466937`
Commit: `195b8c74af2368dd5dca6ccab3b3d44edfe8462e`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 109 packages built:

- alpaca
- beets (python313Packages.beets)
- beets-minimal (python313Packages.beets-minimal)
- beets-minimal.dist (python313Packages.beets-minimal.dist)
- beets-minimal.doc (python313Packages.beets-minimal.doc)
- beets-minimal.man (python313Packages.beets-minimal.man)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- cavalcade
- cavalcade.dist
- cobang
- cosmic-greeter
- exaile
- gtg
- mediagoblin
- mediagoblin.dist
- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-bandcamp.dist (mopidyPackages.mopidy-bandcamp.dist)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-iris.dist (mopidyPackages.mopidy-iris.dist)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-jellyfin.dist (mopidyPackages.mopidy-jellyfin.dist)
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-listenbrainz.dist (mopidyPackages.mopidy-listenbrainz.dist)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-local.dist (mopidyPackages.mopidy-local.dist)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mopify.dist (mopidyPackages.mopidy-mopify.dist)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpd.dist (mopidyPackages.mopidy-mpd.dist)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-mpris.dist (mopidyPackages.mopidy-mpris.dist)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-muse.dist (mopidyPackages.mopidy-muse.dist)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- mopidy-musicbox-webclient.dist (mopidyPackages.mopidy-musicbox-webclient.dist)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-notify.dist (mopidyPackages.mopidy-notify.dist)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-podcast.dist (mopidyPackages.mopidy-podcast.dist)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- mopidy-scrobbler.dist (mopidyPackages.mopidy-scrobbler.dist)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-somafm.dist (mopidyPackages.mopidy-somafm.dist)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-soundcloud.dist (mopidyPackages.mopidy-soundcloud.dist)
- mopidy-spotify (mopidyPackages.mopidy-spotify)
- mopidy-spotify.dist (mopidyPackages.mopidy-spotify.dist)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-subidy.dist (mopidyPackages.mopidy-subidy.dist)
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tidal.dist (mopidyPackages.mopidy-tidal.dist)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- mopidy-tunein.dist (mopidyPackages.mopidy-tunein.dist)
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- mopidy-ytmusic.dist (mopidyPackages.mopidy-ytmusic.dist)
- nwg-displays
- nwg-displays.dist
- orca
- pantheon.elementary-session-settings
- pitivi
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets-alternatives
- python312Packages.beets-alternatives.dist
- python312Packages.beets-audible
- python312Packages.beets-audible.dist
- python312Packages.beets-minimal
- python312Packages.beets-minimal.dist
- python312Packages.beets-minimal.doc
- python312Packages.beets-minimal.man
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.gst-python
- python312Packages.gst-python.dev
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- python313Packages.gst-python
- python313Packages.gst-python.dev
- quodlibet
- quodlibet-full
- quodlibet-full.dist
- quodlibet-full.doc
- quodlibet-without-gst-plugins
- quodlibet-without-gst-plugins.dist
- quodlibet-without-gst-plugins.doc
- quodlibet-xine
- quodlibet-xine-full
- quodlibet-xine-full.dist
- quodlibet-xine-full.doc
- quodlibet-xine.dist
- quodlibet-xine.doc
- quodlibet.dist
- quodlibet.doc
- soundconverter
- soundconverter.dist
- supergee
- x11docker
- xpra
- xpra.dist

---

Error logs: `x86_64-linux`

xpraWithNvenc
<pre>
/nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/BGRX_to_YUV444.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
