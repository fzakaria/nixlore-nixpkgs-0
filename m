From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "Merge remote-tracking branch 'origin/master' into staging-next"
Date: Sat, 23 Aug 2025 15:03:03 +0000
Message-ID: <436200.c3217090008@nixpkgs.nixlore.dev>
In-Reply-To: <436200@nixpkgs.nixlore.dev>
References: <436200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436200#issuecomment-3217090008
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436200`
Commit: `4bd0b9c7ab548711a03922851eebef7bc2ce9f1b`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 26 packages failed to build:

- blockstream-electrs
- expliot
- expliot.dist
- harlequin
- harlequin.dist
- opshin
- opshin.dist
- python312Packages.ledger-agent
- python312Packages.ledger-agent.dist
- python312Packages.ledgerblue
- python312Packages.ledgerblue.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.timetagger
- python312Packages.timetagger.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.timetagger
- python313Packages.timetagger.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- timetagger
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 161 packages built:

- basicswap
- basicswap.dist
- bitcoin
- bitcoin-knots
- bitcoind
- bitcoind-knots
- chameleon-cli
- chatbox
- chhoto-url
- clouddrive2
- crush
- draupnir
- gitaly
- gitlab
- gitlab-container-registry
- gitlab-ee
- gitlab-pages
- gitlab-workhorse
- home-assistant-cli
- home-assistant-cli.dist
- home-assistant-component-tests.alarmdecoder
- home-assistant-component-tests.homematic
- home-assistant-component-tests.vultr
- jellyfin-tui
- kdiskmark
- nginxMainline
- nginxMainline.doc
- nginxQuic
- nginxQuic.doc
- nixpkgs-manual
- python312Packages.adext
- python312Packages.adext.dist
- python312Packages.alarmdecoder
- python312Packages.alarmdecoder.dist
- python312Packages.bcf
- python312Packages.bcf.dist
- python312Packages.click-shell
- python312Packages.click-shell.dist
- python312Packages.ecpy
- python312Packages.ecpy.dist
- python312Packages.fastmri
- python312Packages.fastmri.dist
- python312Packages.finetuning-scheduler
- python312Packages.finetuning-scheduler.dist
- python312Packages.gluonts
- python312Packages.gluonts.dist
- python312Packages.jsonargparse
- python312Packages.jsonargparse.dist
- python312Packages.lightning
- python312Packages.lightning-utilities
- python312Packages.lightning-utilities.dist
- python312Packages.lightning.dist
- python312Packages.mypy-boto3-directconnect
- python312Packages.mypy-boto3-directconnect.dist
- python312Packages.mypy-boto3-fsx
- python312Packages.mypy-boto3-fsx.dist
- python312Packages.mypy-boto3-medialive
- python312Packages.mypy-boto3-medialive.dist
- python312Packages.mypy-boto3-servicediscovery
- python312Packages.mypy-boto3-servicediscovery.dist
- python312Packages.mypy-boto3-workspaces
- python312Packages.mypy-boto3-workspaces.dist
- python312Packages.netdisco
- python312Packages.netdisco.dist
- python312Packages.nox
- python312Packages.nox.dist
- python312Packages.pyftdi
- python312Packages.pyftdi.dist
- python312Packages.pyhomematic
- python312Packages.pyhomematic.dist
- python312Packages.pyi2cflash
- python312Packages.pyi2cflash.dist
- python312Packages.pynamecheap
- python312Packages.pynamecheap.dist
- python312Packages.pynanoleaf
- python312Packages.pynanoleaf.dist
- python312Packages.pyspiflash
- python312Packages.pyspiflash.dist
- python312Packages.pytorch-lightning
- python312Packages.pytorch-lightning.dist
- python312Packages.sqlfmt
- python312Packages.sqlfmt.dist
- python312Packages.sunwatcher
- python312Packages.sunwatcher.dist
- python312Packages.torchmetrics
- python312Packages.torchmetrics.dist
- python312Packages.typer-shell
- python312Packages.typer-shell.dist
- python312Packages.vultr
- python312Packages.vultr.dist
- python313Packages.adext
- python313Packages.adext.dist
- python313Packages.alarmdecoder
- python313Packages.alarmdecoder.dist
- python313Packages.bcf
- python313Packages.bcf.dist
- python313Packages.click-shell
- python313Packages.click-shell.dist
- python313Packages.ecpy
- python313Packages.ecpy.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.finetuning-scheduler
- python313Packages.finetuning-scheduler.dist
- python313Packages.gluonts
- python313Packages.gluonts.dist
- python313Packages.jsonargparse
- python313Packages.jsonargparse.dist
- python313Packages.lightning
- python313Packages.lightning-utilities
- python313Packages.lightning-utilities.dist
- python313Packages.lightning.dist
- python313Packages.mypy-boto3-directconnect
- python313Packages.mypy-boto3-directconnect.dist
- python313Packages.mypy-boto3-fsx
- python313Packages.mypy-boto3-fsx.dist
- python313Packages.mypy-boto3-medialive
- python313Packages.mypy-boto3-medialive.dist
- python313Packages.mypy-boto3-servicediscovery
- python313Packages.mypy-boto3-servicediscovery.dist
- python313Packages.mypy-boto3-workspaces
- python313Packages.mypy-boto3-workspaces.dist
- python313Packages.netdisco
- python313Packages.netdisco.dist
- python313Packages.nox
- python313Packages.nox.dist
- python313Packages.pyftdi
- python313Packages.pyftdi.dist
- python313Packages.pyhomematic
- python313Packages.pyhomematic.dist
- python313Packages.pyi2cflash
- python313Packages.pyi2cflash.dist
- python313Packages.pynamecheap
- python313Packages.pynamecheap.dist
- python313Packages.pynanoleaf
- python313Packages.pynanoleaf.dist
- python313Packages.pyspiflash
- python313Packages.pyspiflash.dist
- python313Packages.pytorch-lightning
- python313Packages.pytorch-lightning.dist
- python313Packages.sqlfmt
- python313Packages.sqlfmt.dist
- python313Packages.sunwatcher
- python313Packages.sunwatcher.dist
- python313Packages.torchmetrics
- python313Packages.torchmetrics.dist
- python313Packages.typer-shell
- python313Packages.typer-shell.dist
- python313Packages.vultr
- python313Packages.vultr.dist
- release-plz
- simplotask
- spicedb
- tageditor
- tfmigrate
- tiled
- tiled.dev
- urlwatch
- urlwatch.dist
- vimPlugins.avante-nvim
- zizmor

---

Error logs: `x86_64-linux`

harlequin
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built harlequin-2.1.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/harlequin-2.1.2...OK
Repacking wheel as ./harlequin-2.1.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for harlequin-2.1.2-py3-none-any.whl
  - tree-sitter<0.25.0,>=0.23.0 not satisfied by version 0.25.0</pre>
