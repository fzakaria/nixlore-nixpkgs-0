From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.05] amazon-q-cli: 1.12.1 -> 1.13.1; add darwin to supported platforms
Date: Sat, 26 Jul 2025 01:20:04 +0000
Message-ID: <428466.c3120910187@nixpkgs.nixlore.dev>
In-Reply-To: <428466@nixpkgs.nixlore.dev>
References: <428466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428466#issuecomment-3120910187
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with sandbox=relaxed or true, but seems likely to be pre-existing.

## `nixpkgs-review` result for [#428466](https://github.com/NixOS/nixpkgs/pull/428466)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428466 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16533717183

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amazon-q-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amazon-q-cli

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- amazon-q-cli

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- amazon-q-cli
