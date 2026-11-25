From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] beamPackages.erlang: 27.3.4.19 -> 27.3.4.20, 28.5.0.8 -> 28.5.0.9, 29.1.2 -> 29.1.3
Date: Wed, 25 Nov 2026 02:56:13 +0000
Message-ID: <592693.c7151382798@nixpkgs.nixlore.dev>
In-Reply-To: <592693@nixpkgs.nixlore.dev>
References: <592693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592693#issuecomment-7151382798
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592693 --additional-package plausible.tests --additional-package ejabberd.tests`
Commit: `e2f903f1ec818e62c0332face9a99c72cccec62f`

---
### `x86_64-linux`

  ⏩ 4 packages marked as broken and skipped:

- firezone-server
- firezone-server-domain
- firezone-server-api
- firezone-server-web

  ✅ 2 tests built:

- plausible.tests.plausible
- ejabberd.tests.ejabberd

  ✅ 121 packages built:

- akkoma
- erlang_27 (beam27Packages.erlang)
- beam27Packages.rebar
- elixir (beam27Packages.elixir, elixir_1_18)
- beam27Packages.hex
- beam27Packages.erlfmt
- beam27Packages.rebar3-proper
- erlang (beam28Packages.erlang, erlang_28)
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam27Packages.rebar3
- beam27Packages.pc
- beam28Packages.hex
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.elvis-erlang
- beam27Packages.expert
- rebar (beam28Packages.rebar)
- elixir_1_19 (beam28Packages.elixir_1_19)
- beam27Packages.elixir_1_20
- beam29Packages.elixir_1_20
- beam29Packages.elvis-erlang
- beam29Packages.erlang
- beam27Packages.rebar3-nix
- rebar3 (beam28Packages.rebar3)
- beam28Packages.elixir_1_20
- beam29Packages.elixir (beam29Packages.elixir_1_18)
- beam29Packages.hex
- beam29Packages.rebar
- beam29Packages.rebar3
- beam29Packages.erlfmt
- beam29Packages.rebar3-proper
- elixir-ls (beam27Packages.elixir-ls)
- beam28Packages.ex_doc
- beam29Packages.pc
- beamMinimal27Packages.elixir_1_17
- beam29Packages.rebar3-nix
- beamMinimal27Packages.elixir_1_19
- beamMinimal27Packages.elixir_1_20
- erlfmt (beam28Packages.erlfmt)
- beamMinimal27Packages.erlang
- elvis-erlang (beam28Packages.elvis-erlang)
- beam29Packages.elixir-ls
- lfe (beam27Packages.lfe)
- beam27Packages.elixir_1_19
- beam29Packages.livebook
- beamMinimal27Packages.lfe
- beamMinimal27Packages.pc
- beamMinimal27Packages.rebar
- beamMinimal27Packages.rebar3
- beamMinimal27Packages.rebar3-nix
- beam27Packages.webdriver
- beamMinimal27Packages.webdriver
- beam28Packages.pc
- beam28Packages.webdriver
- beam28Packages.elixir-ls
- beam29Packages.webdriver
- beam28Packages.rebar3-proper
- beam28Packages.livebook
- beam28Packages.expert
- elixir_1_17 (beam27Packages.elixir_1_17)
- beam29Packages.ex_doc
- beamMinimal27Packages.erlfmt
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beamMinimal28Packages.erlang
- beamMinimal27Packages.hex
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.pc
- beamMinimal28Packages.elixir_1_20
- beamMinimal28Packages.webdriver
- beamMinimal29Packages.elixir (beamMinimal29Packages.elixir_1_18)
- beamMinimal29Packages.elixir-ls
- beamMinimal29Packages.elixir_1_20
- beam27Packages.livebook
- beamMinimal29Packages.erlang
- beamMinimal28Packages.rebar
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.hex
- beamMinimal29Packages.hex
- beam29Packages.expert
- beamMinimal28Packages.rebar3-proper
- beamMinimal29Packages.rebar3
- livebook (beamMinimal28Packages.livebook)
- beam28Packages.rebar3-nix
- beamMinimal28Packages.erlfmt
- cl
- couchdb3
- beamMinimal27Packages.rebar3-proper
- beamMinimal29Packages.webdriver
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.rebar3-nix
- beamMinimal29Packages.rebar
- mix2nix
- beamMinimal29Packages.ex_doc
- beamMinimal28Packages.elixir-ls
- beamMinimal29Packages.pc
- beamMinimal27Packages.elvis-erlang
- beamMinimal29Packages.expert
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elvis-erlang
- beamMinimal27Packages.expert
- beamMinimal27Packages.livebook
- beamMinimal29Packages.livebook
- wings
- beamMinimal27Packages.ex_doc
- protoc-gen-elixir
- beamMinimal29Packages.rebar3-proper
- beamMinimal29Packages.rebar3-nix
- beamMinimal28Packages.expert
- rabbitmq-server
- beamMinimal29Packages.erlfmt
- beamMinimal27Packages.elixir-ls
- beamMinimal29Packages.elvis-erlang
- yaws
- mercury
- gleam
- tsung
- notmuch-bower
- pinchflat
- plausible
- ejabberd
- mobilizon
- pleroma
