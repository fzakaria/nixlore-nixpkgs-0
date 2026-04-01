From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [25.11] {openexr_2,ilmbase}: Replace meta.insecure with meta.knownVulnerabilities
Date: Wed, 01 Apr 2026 10:41:05 +0000
Message-ID: <505423.c4169160215@nixpkgs.nixlore.dev>
In-Reply-To: <505423@nixpkgs.nixlore.dev>
References: <505423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505423#issuecomment-4169160215
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505423`
Commit: `4cbe1b6776df53e3520c6ca407b96a1e9324bfaf`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- gimp2Plugins.resynthesizer
- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gimplensfun
- gimpPlugins.lqrPlugin
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- haskellPackages.gegl
- haskellPackages.gegl.doc

  :white_check_mark: 47 packages built:

- art
- bambu-studio
- bambu-studio.debug
- color-transformation-language
- darktable
- gegl
- gegl.dev
- gegl.devdoc
- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimp-with-plugins.man
- gimp.dev (gimpPlugins.gimp.dev)
- gimp.devdoc (gimpPlugins.gimp.devdoc)
- gimp.man (gimpPlugins.gimp.man)
- gimp2 (gimp2Plugins.gimp)
- gimp2-with-plugins
- gimp2-with-plugins.man
- gimp2.dev (gimp2Plugins.gimp.dev)
- gimp2.man (gimp2Plugins.gimp.man)
- gimp2Plugins.bimp
- gimp2Plugins.farbfeld
- gimp2Plugins.fourier
- gimp2Plugins.gimplensfun
- gimp2Plugins.gmic
- gimp2Plugins.lightning
- gimp2Plugins.lqrPlugin
- gimp2Plugins.texturize
- gimp2Plugins.waveletSharpen
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- gnome-photos
- gnome-photos.installedTests
- krita
- krita-plugin-gmic
- nixpkgs-manual
- orca-slicer
- orca-slicer.debug
- photoprism
- prusa-slicer
- prusa-slicer.debug
- super-slicer (super-slicer-latest)
- super-slicer-beta
- super-slicer-beta.debug
- super-slicer.debug (super-slicer-latest.debug)
- toppler
- xapp-thumbnailers

---

Should hopefully be fine…
