From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minizip-ng{-compat}: split compat, fixup cmake options, 4.1.0 -> 4.2.1, strictDeps, add kuflierl as maintainer
Date: Fri, 03 Apr 2026 12:29:41 +0000
Message-ID: <506086.c4183282787@nixpkgs.nixlore.dev>
In-Reply-To: <506086@nixpkgs.nixlore.dev>
References: <506086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506086#issuecomment-4183282787
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506086`
Commit: `7d0dcbb4cebbc6772ec50fee61789083d120aa33`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- djv

  :x: 2 packages failed to build:

- olive-editor (#465896)
- opengamepadui (#505735)

  :white_check_mark: 91 packages built:

- _64gram
- arrow
- art
- ayugram-desktop
- blender
- blendfarm
- colmap
- colmapWithCuda
- dolphin-emu
- embree
- exhibit
- f3d
- f3d.man
- find-billy
- godot (godotPackages.godot, godotPackages_4.godot, godotPackages_4_6.godot, godot_4, godot_4_6)
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_6.godot-mono, godot_4-mono, godot_4_6-mono)
- godot-mono.debug (godotPackages.godot-mono.debug, godotPackages_4.godot-mono.debug, godotPackages_4_6.godot-mono.debug, godot_4-mono.debug, godot_4_6-mono.debug)
- godot-mono.man (godotPackages.godot-mono.man, godotPackages_4.godot-mono.man, godotPackages_4_6.godot-mono.man, godot_4-mono.man, godot_4_6-mono.man)
- godot.debug (godotPackages.godot.debug, godotPackages_4.godot.debug, godotPackages_4_6.godot.debug, godot_4.debug, godot_4_6.debug)
- godot.man (godotPackages.godot.man, godotPackages_4.godot.man, godotPackages_4_6.godot.man, godot_4.man, godot_4_6.man)
- godotPackages.export-template (godotPackages_4.export-template, godotPackages_4_6.export-template)
- godotPackages.export-template-mono (godotPackages_4.export-template-mono, godotPackages_4_6.export-template-mono)
- godotPackages.export-template-mono.debug (godotPackages_4.export-template-mono.debug, godotPackages_4_6.export-template-mono.debug)
- godotPackages.export-template.debug (godotPackages_4.export-template.debug, godotPackages_4_6.export-template.debug)
- godotPackages_4_3.export-template
- godotPackages_4_3.export-template-mono
- godotPackages_4_3.export-template-mono.debug
- godotPackages_4_3.export-template.debug
- godot_4_3 (godotPackages_4_3.godot)
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godot_4_3-mono.debug (godotPackages_4_3.godot-mono.debug)
- godot_4_3-mono.man (godotPackages_4_3.godot-mono.man)
- godot_4_3.debug (godotPackages_4_3.godot.debug)
- godot_4_3.man (godotPackages_4_3.godot.man)
- godotPackages_4_4.export-template
- godotPackages_4_4.export-template-mono
- godotPackages_4_4.export-template-mono.debug
- godotPackages_4_4.export-template.debug
- godot_4_4 (godotPackages_4_4.godot)
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- godot_4_4-mono.debug (godotPackages_4_4.godot-mono.debug)
- godot_4_4-mono.man (godotPackages_4_4.godot-mono.man)
- godot_4_4.debug (godotPackages_4_4.godot.debug)
- godot_4_4.man (godotPackages_4_4.godot.man)
- godotPackages_4_5.export-template
- godotPackages_4_5.export-template-mono
- godotPackages_4_5.export-template-mono.debug
- godotPackages_4_5.export-template.debug
- godot_4_5 (godotPackages_4_5.godot)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_5-mono.debug (godotPackages_4_5.godot-mono.debug)
- godot_4_5-mono.man (godotPackages_4_5.godot-mono.man)
- godot_4_5.debug (godotPackages_4_5.godot.debug)
- godot_4_5.man (godotPackages_4_5.godot.man)
- godsvg
- gpupad
- kotatogram-desktop
- krita
- krita-plugin-gmic
- krita-unwrapped
- linphonePackages.linphone-desktop
- materialgram
- materialx (python313Packages.materialx)
- meshlab
- minizip-ng
- minizip-ng-compat
- opencolorio
- openimageio (python313Packages.openimageio)
- openimageio.bin (python313Packages.openimageio.bin)
- openimageio.dev (python313Packages.openimageio.dev)
- openimageio.doc (python313Packages.openimageio.doc)
- openshadinglanguage (python313Packages.openshadinglanguage)
- openusd
- pixelorama
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.openusd
- python313Packages.pymeshlab
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.materialx
- python314Packages.openimageio
- python314Packages.openimageio.bin
- python314Packages.openimageio.dev
- python314Packages.openimageio.doc
- python314Packages.openshadinglanguage
- python314Packages.openusd
- python314Packages.pymeshlab
- telegram-desktop
- tlrender
- vtk_9_6

---

Error logs: `x86_64-linux`

olive-editor
<pre>      |                                               ^~~~
/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/include/QtCore/qstring.h:364:5: note: candidate 4: &#x27;template&lt;class ... Args&gt; typename std::enable_if&lt;((sizeof... (Args) &gt;= 2) &amp;&amp; conjunction_v&lt;std::conjunction&lt;std::negation&lt;QtPrivate::treat_as_integral_arg&lt;typename std::remove_cv&lt;Args&gt;::type&gt; &gt;, std::is_convertible&lt;Args, QAnyStringView&gt; &gt;...&gt;), QString&gt;::type QString::arg(Args&amp;&amp; ...) const&#x27;
  364 |     arg(Args &amp;&amp;...args) const
      |     ^~~
/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/include/QtCore/qstring.h:364:5: note: template argument deduction/substitution failed:
/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/include/QtCore/qstring.h: In substitution of &#x27;template&lt;class ... Args&gt; typename std::enable_if&lt;((sizeof... (Args) &gt;= 2) &amp;&amp; conjunction_v&lt;std::conjunction&lt;std::negation&lt;QtPrivate::treat_as_integral_arg&lt;typename std::remove_cv&lt;Args&gt;::type&gt; &gt;, std::is_convertible&lt;Args, QAnyStringView&gt; &gt;...&gt;), QString&gt;::type QString::arg(Args&amp;&amp; ...) const [with Args = {olive::core::PixelFormat&amp;, int, int}]&#x27;:
/build/source/app/render/videoparams.cpp:229:74:   required from here
  229 |   return QCoreApplication::translate(&quot;VideoParams&quot;, &quot;Unknown (0x%1)&quot;).arg(format, 0, 16);
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/include/QtCore/qstring.h:364:5: error: no type named &#x27;type&#x27; in &#x27;struct std::enable_if&lt;false, QString&gt;&#x27;
  364 |     arg(Args &amp;&amp;...args) const
      |     ^~~
[ 68%] Building CXX object app/CMakeFiles/libolive-editor.dir/task/render/render.cpp.o
[ 68%] Building CXX object app/CMakeFiles/libolive-editor.dir/task/taskmanager.cpp.o
[ 68%] Building CXX object app/CMakeFiles/libolive-editor.dir/timeline/timelinecoordinate.cpp.o
[ 68%] Building CXX object app/CMakeFiles/libolive-editor.dir/timeline/timelinemarker.cpp.o
make[2]: *** [app/CMakeFiles/libolive-editor.dir/build.make:4399: app/CMakeFiles/libolive-editor.dir/render/videoparams.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:4762: app/CMakeFiles/libolive-editor.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

opengamepadui
<pre>   --&gt; /build/cargo-deps-vendor/source-registry-0/godot-core-0.3.4/src/private.rs:339:36
    |
336 |     unsafe fn push_function(&amp;mut self, function: &amp;dyn Fn() -&gt; String) {
    |                                                  - let&#x27;s call the lifetime of this reference `&#x27;1`
...
339 |         let function = function as *const (dyn Fn() -&gt; String + &#x27;static);
    |                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ type annotation requires that `&#x27;1` must outlive `&#x27;static`
    |
note: raw pointer casts of trait objects cannot extend lifetimes
   --&gt; /build/cargo-deps-vendor/source-registry-0/godot-core-0.3.4/src/private.rs:339:24
    |
339 |         let function = function as *const (dyn Fn() -&gt; String + &#x27;static);
    |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    = note: this was previously accepted by the compiler but was changed recently
    = help: see &lt;https://github.com/rust-lang/rust/issues/141402&gt; for more information

error: could not compile `godot-core` (lib) due to 1 previous error
make[1]: *** [Makefile:48: ../addons/core/bin/libopengamepadui-core.linux.template_debug.x86_64.so] Error 101
make[1]: Leaving directory &#x27;/build/source/extensions&#x27;
make: *** [Makefile:164: addons/core/bin/libopengamepadui-core.linux.template_release.x86_64.so] Error 2</pre>
