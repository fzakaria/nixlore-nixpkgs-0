From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] keycloak: 26.6.4 -> 26.7.0
Date: Wed, 15 Jul 2026 13:41:08 +0000
Message-ID: <542153.c4981244692@nixpkgs.nixlore.dev>
In-Reply-To: <542153@nixpkgs.nixlore.dev>
References: <542153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542153#issuecomment-4981244692
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 542153 -p keycloak -p nixosTests.keycloak`
Commit: [`51159f3fda8a3672af61fe4a327c8141af24ef95`](https://github.com/NixOS/nixpkgs/commit/51159f3fda8a3672af61fe4a327c8141af24ef95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51159f3fda8a3672af61fe4a327c8141af24ef95..pull/542153/head))
Merge: [`bff0a7927471334958b612c79b37683a2bdbd19c`](https://github.com/NixOS/nixpkgs/commit/bff0a7927471334958b612c79b37683a2bdbd19c)

Logs: https://github.com/ap-1/nixpkgs-review-gha/actions/runs/29419586039/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 3 tests built:

- nixosTests.keycloak.mariadb
- nixosTests.keycloak.mysql
- nixosTests.keycloak.postgres

  :white_check_mark: 1 package built:

- keycloak

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- nixosTests.keycloak.mariadb
- nixosTests.keycloak.mysql
- nixosTests.keycloak.postgres

  :white_check_mark: 1 package built:

- keycloak

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- nixosTests.keycloak.mariadb
- nixosTests.keycloak.mysql
- nixosTests.keycloak.postgres

  :white_check_mark: 1 package built:

- keycloak

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- nixosTests.keycloak.mariadb
- nixosTests.keycloak.mysql
- nixosTests.keycloak.postgres

  :white_check_mark: 1 package built:

- keycloak
