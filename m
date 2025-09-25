From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: fix build with gcc15
Date: Thu, 25 Sep 2025 22:30:00 +0000
Message-ID: <446055.c3336128972@nixpkgs.nixlore.dev>
In-Reply-To: <446055@nixpkgs.nixlore.dev>
References: <446055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446055#issuecomment-3336128972
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446055`
Commit: `b95b6d641ef6f188fc0bcf8f114fa7f6805e491d`

---
### `aarch64-darwin`

  :fast_forward: 11 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist
- gridtracker2
- mkchromecast
- mkchromecast.dist
- python2
- python27
- python27Full
- python2Full
- resholve
- resholve.dist

  :x: 230 packages failed to build:

- aaxtomp3
- alpaca
- anarchism
- anup
- apkleaks
- apkleaks.dist
- arelle (python313Packages.arelle)
- arelle.dist (python313Packages.arelle.dist)
- arelle.doc (python313Packages.arelle.doc)
- ariang
- av1an
- aws-sso-cli
- aws-sso-creds
- bash-preexec
- bashup-events32
- bashup-events44
- bats
- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- calcure
- calcure.dist
- crypt4gh (python313Packages.crypt4gh)
- crypt4gh.dist (python313Packages.crypt4gh.dist)
- diagrams-as-code
- diagrams-as-code.dist
- far2l
- faust2firefox
- fzf-git-sh
- git-ftp
- git-open
- gnomeExtensions.taskwhisperer
- gpodder
- granted
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- irpf
- jadx
- lab
- lesspipe
- lixPackageSets.git.nix-direnv
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_93.nix-direnv, lixPackageSets.stable.nix-direnv)
- locate-dominating-file
- mkvtoolnix
- mkvtoolnix-cli
- mons
- mpris-scrobbler
- mpvScripts.autosub
- msmtp
- napalm
- napalm.dist
- nbutools
- nbutools.dist
- nix-direnv
- offpunk
- offpunk.dist
- packcc
- pdf2odt
- pdfmm
- prefect
- prefect.dist
- python312Packages.amqtt
- python312Packages.amqtt.dist
- python312Packages.arelle
- python312Packages.arelle-headless
- python312Packages.arelle-headless.dist
- python312Packages.arelle-headless.doc
- python312Packages.arelle.dist
- python312Packages.arelle.doc
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.bugwarrior
- python312Packages.bugwarrior.dist
- python312Packages.consonance
- python312Packages.consonance.dist
- python312Packages.crypt4gh
- python312Packages.crypt4gh.dist
- python312Packages.diagrams
- python312Packages.diagrams.dist
- python312Packages.dissononce
- python312Packages.dissononce.dist
- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
- python312Packages.graphviz
- python312Packages.graphviz.dist
- python312Packages.junos-eznc
- python312Packages.junos-eznc.dist
- python312Packages.knowit
- python312Packages.knowit.dist
- python312Packages.mkdocs-graphviz
- python312Packages.mkdocs-graphviz.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm.dist
- python312Packages.osc-diagram
- python312Packages.osc-diagram.dist
- python312Packages.pipdeptree
- python312Packages.pipdeptree.dist
- python312Packages.pyhepmc
- python312Packages.pyhepmc.dist
- python312Packages.pytm
- python312Packages.pytm.dist
- python312Packages.pytorchviz
- python312Packages.pytorchviz.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex-hosting-cli
- python312Packages.reflex-hosting-cli.dist
- python312Packages.reflex.dist
- python312Packages.roombapy
- python312Packages.roombapy.dist
- python312Packages.skidl
- python312Packages.skidl.dist
- python312Packages.soco
- python312Packages.soco.dist
- python312Packages.subliminal
- python312Packages.subliminal.dist
- python312Packages.tasklib
- python312Packages.tasklib.dist
- python312Packages.taskw
- python312Packages.taskw-ng
- python312Packages.taskw-ng.dist
- python312Packages.taskw.dist
- python312Packages.transitions
- python312Packages.transitions.dist
- python312Packages.volvooncall
- python312Packages.volvooncall.dist
- python312Packages.yowsup
- python312Packages.yowsup.dist
- python313Packages.amqtt
- python313Packages.amqtt.dist
- python313Packages.arelle-headless
- python313Packages.arelle-headless.dist
- python313Packages.arelle-headless.doc
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.consonance
- python313Packages.consonance.dist
- python313Packages.diagrams
- python313Packages.diagrams.dist
- python313Packages.dissononce
- python313Packages.dissononce.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.graphviz
- python313Packages.graphviz.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.knowit
- python313Packages.knowit.dist
- python313Packages.mkdocs-graphviz
- python313Packages.mkdocs-graphviz.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm.dist
- python313Packages.osc-diagram
- python313Packages.osc-diagram.dist
- python313Packages.pipdeptree
- python313Packages.pipdeptree.dist
- python313Packages.pyhepmc
- python313Packages.pyhepmc.dist
- python313Packages.pytm
- python313Packages.pytm.dist
- python313Packages.pytorchviz
- python313Packages.pytorchviz.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex-hosting-cli
- python313Packages.reflex-hosting-cli.dist
- python313Packages.reflex.dist
- python313Packages.roombapy
- python313Packages.roombapy.dist
- python313Packages.soco
- python313Packages.soco.dist
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.tasklib
- python313Packages.tasklib.dist
- python313Packages.taskw
- python313Packages.taskw-ng
- python313Packages.taskw-ng.dist
- python313Packages.taskw.dist
- python313Packages.transitions
- python313Packages.transitions.dist
- python313Packages.volvooncall
- python313Packages.volvooncall.dist
- python313Packages.yowsup
- python313Packages.yowsup.dist
- quark-engine
- quark-engine.dist
- radicle-httpd
- radicle-job
- radicle-node
- radicle-tui
- sbomnix
- sbomnix.dist
- shunit2
- soco-cli
- soco-cli.dist
- sourcegit
- stackit-cli
- syncthingtray
- syncthingtray-minimal
- taskwarrior2
- teleport (teleport_17)
- teleport.client (teleport_17.client)
- teleport_16
- teleport_16.client
- teleport_18
- teleport_18.client
- texmacs
- vit
- vit.dist
- wireviz
- wireviz.dist
- xdg-utils
- yadm
