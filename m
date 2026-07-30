From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: fix tests broken due to virtualenv update
Date: Thu, 30 Jul 2026 01:30:22 +0000
Message-ID: <546940.c5125285797@nixpkgs.nixlore.dev>
In-Reply-To: <546940@nixpkgs.nixlore.dev>
References: <546940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546940#issuecomment-5125285797
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 546940`
Commit: [`1887e062010d51c9a471419bee147d881bb020fb`](https://github.com/NixOS/nixpkgs/commit/1887e062010d51c9a471419bee147d881bb020fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1887e062010d51c9a471419bee147d881bb020fb..pull/546940/head))
Merge: [`1f11b5f348c82fc5b64f53f41c5134623fc7bc22`](https://github.com/NixOS/nixpkgs/commit/1f11b5f348c82fc5b64f53f41c5134623fc7bc22)

Logs: https://github.com/hatch01/nixpkgs-review-gha/actions/runs/30419170818/attempts/5

---
### `x86_64-linux`

  :x: 1 package failed to build:

- poetryPlugins.poetry-plugin-migrate

  :white_check_mark: 5 packages built:

- poetry
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up

---
### `aarch64-linux`

  :x: 1 package failed to build:

- poetryPlugins.poetry-plugin-migrate

  :white_check_mark: 5 packages built:

- poetry
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- poetryPlugins.poetry-plugin-migrate

  :white_check_mark: 5 packages built:

- poetry
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up
