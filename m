From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qownnotes: add aspell support
Date: Fri, 03 Oct 2025 18:12:23 +0000
Message-ID: <448223.c3366740322@nixpkgs.nixlore.dev>
In-Reply-To: <448223@nixpkgs.nixlore.dev>
References: <448223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448223#issuecomment-3366740322
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448223`
Commit: `6b8b794747b2b71e020106dca2318b8a1dfa25d9`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- beetsPackages.copyartifacts
- beetsPackages.copyartifacts.dist
- beetsPackages.filetote
- beetsPackages.filetote.dist

  :x: 14 packages failed to build:

- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- qownnotes
- supergee

  :white_check_mark: 168 packages built:

- ankiAddons.adjust-sound-volume
- ankiAddons.anki-connect
- ankiAddons.anki-quizlet-importer-extended
- ankiAddons.local-audio-yomichan
- ankiAddons.passfail2
- ankiAddons.puppy-reinforcement
- ankiAddons.recolor
- ankiAddons.review-heatmap
- ankiAddons.reviewer-refocus-card
- ankiAddons.yomichan-forvo-server
- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- apko
- apx
- apx-gui
- beetsPackages.alternatives
- beetsPackages.alternatives.dist
- beetsPackages.audible
- beetsPackages.audible.dist
- beetsPackages.beets-minimal
- beetsPackages.beets-minimal.dist
- beetsPackages.beets-minimal.doc
- beetsPackages.beets-minimal.man
- beyond-all-reason
- bloop
- buildah
- buildah.man
- cargo-chef
- cargo-temp
- cri-o
- cri-o.man
- datafusion-cli
- deno
- era
- errbot
- errbot.dist
- exercism
- fastddsgen
- fastly
- flexget
- flexget.dist
- flintlock
- freecad
- gleam
- google-chrome
- hotspot
- hyprlock
- img
- k3s
- k3s_1_31
- k3s_1_32
- kdePackages.qodeassist-plugin
- krunvm
- mdserve
- netflix
- out-of-tree
- php81Extensions.opentelemetry
- php82Extensions.opentelemetry
- php83Extensions.opentelemetry
- php84Extensions.opentelemetry
- podman
- podman-desktop
- podman.man
- prometheus-ebpf-exporter
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- python312Packages.hcloud
- python312Packages.hcloud.dist
- python312Packages.misoc
- python312Packages.misoc.dist
- python312Packages.python-telegram-bot
- python312Packages.python-telegram-bot.dist
- python312Packages.snakemake
- python312Packages.snakemake-executor-plugin-cluster-generic
- python312Packages.snakemake-executor-plugin-cluster-generic.dist
- python312Packages.snakemake-interface-common
- python312Packages.snakemake-interface-common.dist
- python312Packages.snakemake-interface-executor-plugins
- python312Packages.snakemake-interface-executor-plugins.dist
- python312Packages.snakemake-interface-logger-plugins
- python312Packages.snakemake-interface-logger-plugins.dist
- python312Packages.snakemake-interface-report-plugins
- python312Packages.snakemake-interface-report-plugins.dist
- python312Packages.snakemake-interface-scheduler-plugins
- python312Packages.snakemake-interface-scheduler-plugins.dist
- python312Packages.snakemake-interface-storage-plugins
- python312Packages.snakemake-interface-storage-plugins.dist
- python312Packages.snakemake-storage-plugin-fs
- python312Packages.snakemake-storage-plugin-fs.dist
- python312Packages.snakemake-storage-plugin-s3
- python312Packages.snakemake-storage-plugin-s3.dist
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.snakemake.dist
- python312Packages.temporalio
- python312Packages.temporalio.dist
- python313Packages.hcloud
- python313Packages.hcloud.dist
- python313Packages.misoc
- python313Packages.misoc.dist
- python313Packages.python-telegram-bot
- python313Packages.python-telegram-bot.dist
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-executor-plugin-cluster-generic.dist
- python313Packages.snakemake-interface-common
- python313Packages.snakemake-interface-common.dist
- python313Packages.snakemake-interface-executor-plugins
- python313Packages.snakemake-interface-executor-plugins.dist
- python313Packages.snakemake-interface-logger-plugins
- python313Packages.snakemake-interface-logger-plugins.dist
- python313Packages.snakemake-interface-report-plugins
- python313Packages.snakemake-interface-report-plugins.dist
- python313Packages.snakemake-interface-scheduler-plugins
- python313Packages.snakemake-interface-scheduler-plugins.dist
- python313Packages.snakemake-interface-storage-plugins
- python313Packages.snakemake-interface-storage-plugins.dist
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-fs.dist
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-s3.dist
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- snakemake.dist (python313Packages.snakemake.dist)
- python313Packages.temporalio
- python313Packages.temporalio.dist
- qtcreator
- qtcreator.dev
- quarto
- quartoMinimal
- ramalama
- ramalama.dist
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.mivisionx-cpu
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- runc
- runc.man
- rustc-demangle
- saga
- sh4d0wup
- silverbullet
- slimserver
- tailwindcss_4
- tfswitch
- vimPlugins.ddc-filter-matcher_head
- vimPlugins.ddc-filter-sorter_rank
- vimPlugins.ddc-fuzzy
- vimPlugins.ddc-source-around
- vimPlugins.ddc-source-file
- vimPlugins.ddc-source-lsp
- vimPlugins.ddc-ui-native
- vimPlugins.ddc-ui-pum
- vimPlugins.ddc-vim
- vimPlugins.denops-vim
- vimPlugins.peek-nvim
- vimPlugins.vim-pluto
- vscode-extensions.docker.docker
- vscode-extensions.eamodio.gitlens
- vscode-extensions.ethersync.ethersync
- vscode-extensions.ms-azuretools.vscode-containers
- waypaper
- waypaper.dist
- windmill

---

Error logs: `x86_64-linux`

qownnotes
<pre>	/homeless-shelter/.cache/fontconfig
	/var/cache/fontconfig

Fontconfig error: No writable cache directories
	/homeless-shelter/.cache/fontconfig
	/var/cache/fontconfig
Warning: Detected locale &quot;C&quot; with character encoding &quot;ANSI_X3.4-1968&quot;, which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to &quot;C.UTF-8&quot; instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information. (:0, )
Warning: could not connect to display :99 (:0, )
Warning: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin. (:0, )
Info: Could not load the Qt platform plugin &quot;xcb&quot; in &quot;&quot; even though it was found. (:0, )
Fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc, xcb.
 (:0, )
/nix/store/0ka0z8g902wm7j1jbj7vgd03pfwk2d5c-xvfb-run-1+g87f6705/bin/.xvfb-run-wrapped: line 181:  1739 Aborted                    (core dumped) DISPLAY=:$SERVERNUM XAUTHORITY=$AUTHFILE &quot;$@&quot;
/nix/store/0ka0z8g902wm7j1jbj7vgd03pfwk2d5c-xvfb-run-1+g87f6705/bin/.xvfb-run-wrapped: line 186: kill: (1730) - No such process
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/8g1yv8cp5jmk0srf0ahzz9nbgbp5adzp-qownnotes-25.10.0/share/bash-completion/completions/qownnotes.bash&#x27; does not exist or has zero size</pre>
