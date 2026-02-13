From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beamPackages.buildMix: move to fixed point builder and hooks
Date: Fri, 13 Feb 2026 15:08:36 +0000
Message-ID: <475224.c3897717441@nixpkgs.nixlore.dev>
In-Reply-To: <475224@nixpkgs.nixlore.dev>
References: <475224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475224#issuecomment-3897717441
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475224 --additional-package pleroma.tests --additional-package rabbitmq-server.tests --additional-package mobilizon.tests --additional-package ejabberd.tests --skip-package mercury`
Commit: `9cbc309fb9fdc60e3773c0417c43600a363ec05e`

---
### `x86_64-linux`

  :white_check_mark: 32 packages built:

- akkoma
- beam26Packages.beamCopySourceHook (beam27Packages.beamCopySourceHook, beam28Packages.beamCopySourceHook, beamMinimal26Packages.beamCopySourceHook, beamMinimal27Packages.beamCopySourceHook, beamMinimal28Packages.beamCopySourceHook)
- beam26Packages.beamModuleInstallHook (beam27Packages.beamModuleInstallHook, beam28Packages.beamModuleInstallHook, beamMinimal26Packages.beamModuleInstallHook, beamMinimal27Packages.beamModuleInstallHook, beamMinimal28Packages.beamModuleInstallHook)
- beam26Packages.ex_doc
- beam26Packages.livebook
- beam26Packages.mixAppConfigPatchHook (beam27Packages.mixAppConfigPatchHook, beam28Packages.mixAppConfigPatchHook, beamMinimal26Packages.mixAppConfigPatchHook, beamMinimal27Packages.mixAppConfigPatchHook, beamMinimal28Packages.mixAppConfigPatchHook)
- beam26Packages.mixBuildDirHook (beam27Packages.mixBuildDirHook, beam28Packages.mixBuildDirHook, beamMinimal26Packages.mixBuildDirHook, beamMinimal27Packages.mixBuildDirHook, beamMinimal28Packages.mixBuildDirHook)
- beam26Packages.mixCompileHook (beam27Packages.mixCompileHook, beam28Packages.mixCompileHook, beamMinimal26Packages.mixCompileHook, beamMinimal27Packages.mixCompileHook, beamMinimal28Packages.mixCompileHook)
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.livebook
- beam28Packages.ex_doc
- beam28Packages.livebook
- beamMinimal26Packages.ex_doc
- beamMinimal26Packages.livebook
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.livebook
- beamMinimal28Packages.ex_doc
- livebook (beamMinimal28Packages.livebook)
- ejabberd.tests.ejabberd
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- lexical
- mobilizon
- mobilizon.tests.mobilizon
- next-ls
- pinchflat
- plausible
- pleroma
- pleroma.tests.pleroma
- protoc-gen-elixir
- rabbitmq-server.tests.vm-test
