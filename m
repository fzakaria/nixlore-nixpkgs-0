From: "kivikakk" <kivikakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRebar3: enable deterministic builds
Date: Mon, 18 Aug 2025 11:56:30 +0000
Message-ID: <434713.c3196345362@nixpkgs.nixlore.dev>
In-Reply-To: <434713@nixpkgs.nixlore.dev>
References: <434713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434713#issuecomment-3196345362
X-GitHub-Login: kivikakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434713`
Commit: `bccaba9e26dd936fab88777155f57aee0d1ee41c`

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- beam28Packages.elvis-erlang
- beam28Packages.erlang-ls
- beam28Packages.pc
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlang-ls
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper

  :white_check_mark: 28 packages built:

- akkoma
- beam26Packages.elvis-erlang
- beam26Packages.erlang-ls
- beam26Packages.lfe (beam26Packages.lfe_2_1)
- beam26Packages.pc
- beam26Packages.rebar3-nix
- beam26Packages.rebar3-proper
- elvis-erlang (beam27Packages.elvis-erlang)
- erlang-ls (beam27Packages.erlang-ls)
- lfe (beam27Packages.lfe, lfe_2_1)
- beam27Packages.pc
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- beamMinimal26Packages.elvis-erlang
- beamMinimal26Packages.erlang-ls
- beamMinimal26Packages.lfe (beamMinimal26Packages.lfe_2_1)
- beamMinimal26Packages.pc
- beamMinimal26Packages.rebar3-nix
- beamMinimal26Packages.rebar3-proper
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.erlang-ls
- beamMinimal27Packages.lfe (beamMinimal27Packages.lfe_2_1)
- beamMinimal27Packages.pc
- beamMinimal27Packages.rebar3-nix
- beamMinimal27Packages.rebar3-proper
- mobilizon
- pinchflat
- pleroma
