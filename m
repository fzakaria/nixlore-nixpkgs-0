From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.avante-nvim: 0.1.2 -> 0.2.3
Date: Wed, 26 Aug 2026 19:49:03 +0000
Message-ID: <556691.c5430309232@nixpkgs.nixlore.dev>
In-Reply-To: <556691@nixpkgs.nixlore.dev>
References: <556691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556691#issuecomment-5430309232
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556691`
Commit: `b421c0f9baf1a4432a61c1a4a2ebed68d9a266d2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vimPlugins.avante-nvim

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vimPlugins.avante-nvim

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- vimPlugins.avante-nvim

---

vimPlugins.avante-nvim
<pre>  - avante.utils.lsp
  - avante.utils.path
  - avante.utils.platform
  - avante.utils.promptLogger
  - avante.utils.prompts
  - avante.utils.root
  - avante.utils.streaming_json_parser
  - avante.utils.test
  - avante.utils.tokens
  - avante_lib
  - cmp_avante.commands
  - cmp_avante.mentions
  - cmp_avante.shortcuts
All lua modules were checked.

Require check failed for the following modules:
  - avante.sidebar

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>
