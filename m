From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlTestHook: use meta.badPlatforms to allow usage of lib.meta.availableOn; libpqxx: use lib.meta.availableOn to only run tests when supported
Date: Mon, 02 Mar 2026 12:08:10 +0000
Message-ID: <493674.c3983993864@nixpkgs.nixlore.dev>
In-Reply-To: <493674@nixpkgs.nixlore.dev>
References: <493674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493674#issuecomment-3983993864
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493674`
Commit: `f1d081c57073e7337b0d19ff18614e1b6136fcc7`

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- libpqxx
- libpqxx.dev

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- libpqxx
- libpqxx.dev
