From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: 0.60.1 -> 0.61.1
Date: Sat, 10 Oct 2026 17:25:35 +0000
Message-ID: <572547.r5480098168@nixpkgs.nixlore.dev>
In-Reply-To: <572547@nixpkgs.nixlore.dev>
References: <572547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572547#pullrequestreview-5480098168
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It works on my repository, even in that repository using the gofumpt plugin.
(0.61.1 improved compatibility with the gofumpt plugin from 0.61.0.)

LGTM.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572547`
Commit: `49eaff1c0969d465ba8d1207c103ccbede3bcdab`

---
### `x86_64-linux`

  ✅ 15 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-dockerfile

---
### `aarch64-linux`

  ✅ 15 packages built:

- dprint
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.g-plane-markup_fmt

---
### `aarch64-darwin`

  ✅ 15 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

Reviewed-by: kachick <kachick@users.noreply.github.com>
