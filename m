From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] nixos/freshrss: fix loading extensions' static content
Date: Thu, 07 Aug 2025 00:24:43 +0000
Message-ID: <431314.c3162015075@nixpkgs.nixlore.dev>
In-Reply-To: <431314@nixpkgs.nixlore.dev>
References: <431314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431314#issuecomment-3162015075
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431314  -p nixosTests.freshrss`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16791827674

---
### `x86_64-linux`

  :white_check_mark: 6 tests built:

- nixosTests.freshrss.caddy-sqlite
- nixosTests.freshrss.extensions
- nixosTests.freshrss.http-auth
- nixosTests.freshrss.nginx-sqlite
- nixosTests.freshrss.none-auth
- nixosTests.freshrss.pgsql

---
### `aarch64-linux`

  :white_check_mark: 6 tests built:

- nixosTests.freshrss.caddy-sqlite
- nixosTests.freshrss.extensions
- nixosTests.freshrss.http-auth
- nixosTests.freshrss.nginx-sqlite
- nixosTests.freshrss.none-auth
- nixosTests.freshrss.pgsql
