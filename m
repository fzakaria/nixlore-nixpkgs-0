From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] erlang: 26.2.5.13 -> 26.2.5.14, 27.3.4.1 -> 27.3.4.2, 28.0.1 -> 28.0.2
Date: Fri, 18 Jul 2025 15:24:25 +0000
Message-ID: <426357.c3089842606@nixpkgs.nixlore.dev>
In-Reply-To: <426357@nixpkgs.nixlore.dev>
References: <426357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426357#issuecomment-3089842606
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426357`
Commit: `125dc064c2ee0321a81f34ba9e86468b3fff8a48`

---
### `aarch64-linux`

  :white_check_mark: 97 packages built:

- akkoma
- beam26Packages.elixir (beam26Packages.elixir_1_18)
- beam26Packages.elixir-ls
- beam26Packages.elixir_1_14
- beam26Packages.elixir_1_15
- beam26Packages.elixir_1_16
- beam26Packages.elixir_1_17
- beam26Packages.elvis-erlang
- erlang_26 (beam26Packages.erlang)
- beam26Packages.erlang-ls
- beam26Packages.erlfmt
- beam26Packages.ex_doc
- beam26Packages.hex
- beam26Packages.lfe (beam26Packages.lfe_2_1)
- beam26Packages.pc
- beam26Packages.rebar
- beam26Packages.rebar3
- beam26Packages.rebar3-nix
- beam26Packages.rebar3-proper
- beam26Packages.webdriver
- elixir (beam27Packages.elixir, elixir_1_18)
- elixir-ls (beam27Packages.elixir-ls)
- elixir_1_17 (beam27Packages.elixir_1_17)
- elvis-erlang (beam27Packages.elvis-erlang)
- erlang (beam27Packages.erlang, erlang_27)
- erlang-ls (beam27Packages.erlang-ls)
- erlfmt (beam27Packages.erlfmt)
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.hex
- lfe (beam27Packages.lfe, lfe_2_1)
- beam27Packages.pc
- rebar (beam27Packages.rebar)
- rebar3 (beam27Packages.rebar3)
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- beam27Packages.webdriver
- beamMinimal26Packages.elixir (beamMinimal26Packages.elixir_1_18)
- beamMinimal26Packages.elixir-ls
- beamMinimal26Packages.elixir_1_14
- beamMinimal26Packages.elixir_1_15
- beamMinimal26Packages.elixir_1_16
- beamMinimal26Packages.elixir_1_17
- beamMinimal26Packages.elvis-erlang
- beamMinimal26Packages.erlang
- beamMinimal26Packages.erlang-ls
- beamMinimal26Packages.erlfmt
- beamMinimal26Packages.ex_doc
- beamMinimal26Packages.hex
- beamMinimal26Packages.lfe (beamMinimal26Packages.lfe_2_1)
- beamMinimal26Packages.pc
- beamMinimal26Packages.rebar
- beamMinimal26Packages.rebar3
- beamMinimal26Packages.rebar3-nix
- beamMinimal26Packages.rebar3-proper
- beamMinimal26Packages.webdriver
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beamMinimal27Packages.elixir-ls
- beamMinimal27Packages.elixir_1_17
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.erlang
- beamMinimal27Packages.erlang-ls
- beamMinimal27Packages.erlfmt
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.hex
- beamMinimal27Packages.lfe (beamMinimal27Packages.lfe_2_1)
- beamMinimal27Packages.pc
- beamMinimal27Packages.rebar
- beamMinimal27Packages.rebar3
- beamMinimal27Packages.rebar3-nix
- beamMinimal27Packages.rebar3-proper
- beamMinimal27Packages.webdriver
- cl
- couchdb3
- ejabberd
- erlang_28
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- gleam
- lexical
- livebook
- mercury
- mix2nix
- mobilizon
- next-ls
- notmuch-bower
- pinchflat
- plausible
- pleroma
- protoc-gen-elixir
- rabbitmq-server
- rabbitmq-server.doc
- rabbitmq-server.man
- sonic-pi
- tsung
- wings
- yaws

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- couchdb3

  :white_check_mark: 87 packages built:

- akkoma
- beam26Packages.elixir (beam26Packages.elixir_1_18)
- beam26Packages.elixir-ls
- beam26Packages.elixir_1_14
- beam26Packages.elixir_1_15
- beam26Packages.elixir_1_16
- beam26Packages.elixir_1_17
- beam26Packages.elvis-erlang
- erlang_26 (beam26Packages.erlang)
- beam26Packages.erlang-ls
- beam26Packages.erlfmt
- beam26Packages.ex_doc
- beam26Packages.hex
- beam26Packages.lfe (beam26Packages.lfe_2_1)
- beam26Packages.pc
- beam26Packages.rebar
- beam26Packages.rebar3
- beam26Packages.rebar3-nix
- beam26Packages.rebar3-proper
- beam26Packages.webdriver
- elixir (beam27Packages.elixir, elixir_1_18)
- elixir-ls (beam27Packages.elixir-ls)
- elixir_1_17 (beam27Packages.elixir_1_17)
- elvis-erlang (beam27Packages.elvis-erlang)
- erlang (beam27Packages.erlang, erlang_27)
- erlang-ls (beam27Packages.erlang-ls)
- erlfmt (beam27Packages.erlfmt)
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.hex
- lfe (beam27Packages.lfe, lfe_2_1)
- beam27Packages.pc
- rebar (beam27Packages.rebar)
- rebar3 (beam27Packages.rebar3)
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- beam27Packages.webdriver
- beamMinimal26Packages.elixir (beamMinimal26Packages.elixir_1_18)
- beamMinimal26Packages.elixir-ls
- beamMinimal26Packages.elixir_1_14
- beamMinimal26Packages.elixir_1_15
- beamMinimal26Packages.elixir_1_16
- beamMinimal26Packages.elixir_1_17
- beamMinimal26Packages.elvis-erlang
- beamMinimal26Packages.erlang
- beamMinimal26Packages.erlang-ls
- beamMinimal26Packages.erlfmt
- beamMinimal26Packages.ex_doc
- beamMinimal26Packages.hex
- beamMinimal26Packages.lfe (beamMinimal26Packages.lfe_2_1)
- beamMinimal26Packages.pc
- beamMinimal26Packages.rebar
- beamMinimal26Packages.rebar3
- beamMinimal26Packages.rebar3-nix
- beamMinimal26Packages.rebar3-proper
- beamMinimal26Packages.webdriver
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beamMinimal27Packages.elixir-ls
- beamMinimal27Packages.elixir_1_17
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.erlang
- beamMinimal27Packages.erlang-ls
- beamMinimal27Packages.erlfmt
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.hex
- beamMinimal27Packages.lfe (beamMinimal27Packages.lfe_2_1)
- beamMinimal27Packages.pc
- beamMinimal27Packages.rebar
- beamMinimal27Packages.rebar3
- beamMinimal27Packages.rebar3-nix
- beamMinimal27Packages.rebar3-proper
- beamMinimal27Packages.webdriver
- erlang_28
- gleam
- lexical
- livebook
- mercury
- mix2nix
- mobilizon
- next-ls
- pinchflat
- plausible
- pleroma
- protoc-gen-elixir
- rabbitmq-server
- rabbitmq-server.doc
- rabbitmq-server.man
- tsung
