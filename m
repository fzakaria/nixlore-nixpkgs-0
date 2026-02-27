From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] erlang_28: 28.3.2 -> 28.3.3
Date: Fri, 27 Feb 2026 22:00:49 +0000
Message-ID: <494931.c3975321845@nixpkgs.nixlore.dev>
In-Reply-To: <494931@nixpkgs.nixlore.dev>
References: <494931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494931#issuecomment-3975321845
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494931 --additional-package mobilizon.tests --additional-package couchdb.tests --additional-package pleroma.tests --additional-package ejabberd.tests --additional-package rabbitmq-server.tests --skip-package mercury --skip-package notmuch-bower`
Commit: `ff404e8d4e110a9ad265b803e656e6299cb7f2e4`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- couchdb.tests

  :white_check_mark: 47 packages built:

- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- elixir_1_19 (beam28Packages.elixir_1_19)
- elvis-erlang (beam28Packages.elvis-erlang)
- erlang (beam28Packages.erlang, erlang_28)
- erlfmt (beam28Packages.erlfmt)
- beam28Packages.ex_doc
- beam28Packages.hex
- beam28Packages.livebook
- beam28Packages.pc
- rebar (beam28Packages.rebar)
- rebar3 (beam28Packages.rebar3)
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam28Packages.webdriver
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beamMinimal28Packages.webdriver
- cl
- couchdb3
- ejabberd
- ejabberd.tests.ejabberd
- gleam
- lexical
- mix2nix
- mobilizon.tests.mobilizon
- next-ls
- pinchflat
- pleroma.tests.pleroma
- protoc-gen-elixir
- rabbitmq-server.tests.vm-test
- sonic-pi
- tsung
- wings
- yaws

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- couchdb.tests

  :white_check_mark: 47 packages built:

- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- elixir_1_19 (beam28Packages.elixir_1_19)
- elvis-erlang (beam28Packages.elvis-erlang)
- erlang (beam28Packages.erlang, erlang_28)
- erlfmt (beam28Packages.erlfmt)
- beam28Packages.ex_doc
- beam28Packages.hex
- beam28Packages.livebook
- beam28Packages.pc
- rebar (beam28Packages.rebar)
- rebar3 (beam28Packages.rebar3)
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam28Packages.webdriver
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beamMinimal28Packages.webdriver
- cl
- couchdb3
- ejabberd
- ejabberd.tests.ejabberd
- gleam
- lexical
- mix2nix
- mobilizon.tests.mobilizon
- next-ls
- pinchflat
- pleroma.tests.pleroma
- protoc-gen-elixir
- rabbitmq-server.tests.vm-test
- sonic-pi
- tsung
- wings
- yaws
