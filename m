From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildRebar3: update to use extendMkDerivation and hooks
Date: Tue, 24 Feb 2026 03:39:15 +0000
Message-ID: <493147.c3948732740@nixpkgs.nixlore.dev>
In-Reply-To: <493147@nixpkgs.nixlore.dev>
References: <493147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493147#issuecomment-3948732740
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493147 --additional-package pleroma.tests --additional-package rabbitmq-server.tests --additional-package mobilizon.tests --additional-package ejabberd.tests --skip-package mercury`
Commit: `405d11fccee0846818cbd2a87b09d294687ad077`

---
### `x86_64-linux`

  :white_check_mark: 39 packages built:

- akkoma
- beam26Packages.beamModuleInstallHook (beam27Packages.beamModuleInstallHook, beam28Packages.beamModuleInstallHook, beamMinimal26Packages.beamModuleInstallHook, beamMinimal27Packages.beamModuleInstallHook, beamMinimal28Packages.beamModuleInstallHook)
- beam26Packages.elvis-erlang
- beam26Packages.lfe
- beam26Packages.pc
- beam26Packages.rebar3-nix
- beam26Packages.rebar3-proper
- beam26Packages.rebar3CompileHook (beam27Packages.rebar3CompileHook, beam28Packages.rebar3CompileHook, beamMinimal26Packages.rebar3CompileHook, beamMinimal27Packages.rebar3CompileHook, beamMinimal28Packages.rebar3CompileHook)
- beam26Packages.rebarDevendorPatchHook (beam27Packages.rebarDevendorPatchHook, beam28Packages.rebarDevendorPatchHook, beamMinimal26Packages.rebarDevendorPatchHook, beamMinimal27Packages.rebarDevendorPatchHook, beamMinimal28Packages.rebarDevendorPatchHook)
- beam27Packages.elvis-erlang
- lfe (beam27Packages.lfe)
- beam27Packages.pc
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- elvis-erlang (beam28Packages.elvis-erlang)
- beam28Packages.pc
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beamMinimal26Packages.elvis-erlang
- beamMinimal26Packages.lfe
- beamMinimal26Packages.pc
- beamMinimal26Packages.rebar3-nix
- beamMinimal26Packages.rebar3-proper
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.lfe
- beamMinimal27Packages.pc
- beamMinimal27Packages.rebar3-nix
- beamMinimal27Packages.rebar3-proper
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- ejabberd
- ejabberd.tests.ejabberd
- mobilizon
- mobilizon.tests.mobilizon
- pleroma
- pleroma.tests.pleroma
- rabbitmq-server.tests.vm-test
