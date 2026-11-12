From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.mistral-codestral-nvim: init at 1.1.0
Date: Thu, 12 Nov 2026 17:03:38 +0000
Message-ID: <587065.c6830325070@nixpkgs.nixlore.dev>
In-Reply-To: <587065@nixpkgs.nixlore.dev>
References: <587065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587065#issuecomment-6830325070
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587065 --package vimPlugins.mistral-codestral-nvim`
Commit: `cb9cce8d8aa832d2069918f8eec6fc826f16409d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- vimPlugins.mistral-codestral-nvim

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- vimPlugins.mistral-codestral-nvim

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- vimPlugins.mistral-codestral-nvim

---

vimPlugins.mistral-codestral-nvim
<pre>:Successfully required module: mistral-codestral.virtual_text

======================================================
Require check succeeded for the following modules:
  - mistral-codestral.health
  - mistral-codestral.auth
  - mistral-codestral.advanced
  - mistral-codestral.blink
  - mistral-codestral.http_client
  - mistral-codestral.lsp_utils
  - mistral-codestral
  - mistral-codestral.errors
  - mistral-codestral.virtual_text
All lua modules were checked.

Require check failed for the following modules:
  - mistral-codestral.cmp_source

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

vimPlugins.mistral-codestral-nvim
<pre>:Successfully required module: mistral-codestral

======================================================
Require check succeeded for the following modules:
  - mistral-codestral.blink
  - mistral-codestral.advanced
  - mistral-codestral.auth
  - mistral-codestral.errors
  - mistral-codestral.lsp_utils
  - mistral-codestral.health
  - mistral-codestral.http_client
  - mistral-codestral.virtual_text
  - mistral-codestral
All lua modules were checked.

Require check failed for the following modules:
  - mistral-codestral.cmp_source

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

vimPlugins.mistral-codestral-nvim
<pre>:Successfully required module: mistral-codestral.advanced

======================================================
Require check succeeded for the following modules:
  - mistral-codestral.errors
  - mistral-codestral.virtual_text
  - mistral-codestral
  - mistral-codestral.auth
  - mistral-codestral.health
  - mistral-codestral.http_client
  - mistral-codestral.lsp_utils
  - mistral-codestral.blink
  - mistral-codestral.advanced
All lua modules were checked.

Require check failed for the following modules:
  - mistral-codestral.cmp_source

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>
