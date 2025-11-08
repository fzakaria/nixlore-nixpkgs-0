From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] keycloak: 26.4.1 -> 26.4.2
Date: Sat, 08 Nov 2025 17:36:01 +0000
Message-ID: <455767.c3506742390@nixpkgs.nixlore.dev>
In-Reply-To: <455767@nixpkgs.nixlore.dev>
References: <455767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455767#issuecomment-3506742390
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455767  -p nixosTests.keycloak`
Commit: [`9a8122214cecee9cccd5bc311edcc6346c4c5316`](https://github.com/NixOS/nixpkgs/commit/9a8122214cecee9cccd5bc311edcc6346c4c5316) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a8122214cecee9cccd5bc311edcc6346c4c5316..pull/455767/head))
Merge: [`d016fd7f24eb0d90a72b2f37b54a393aaf0fe3ab`](https://github.com/NixOS/nixpkgs/commit/d016fd7f24eb0d90a72b2f37b54a393aaf0fe3ab)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19196239449

---
### `x86_64-linux`

  :white_check_mark: 3 tests built:

- nixosTests.keycloak.mariadb
- nixosTests.keycloak.mysql
- nixosTests.keycloak.postgres

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- nixosTests.keycloak.mariadb
- nixosTests.keycloak.mysql
- nixosTests.keycloak.postgres
