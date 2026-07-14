From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 26.6.4 -> 26.7.0
Date: Tue, 14 Jul 2026 03:20:28 +0000
Message-ID: <540099.c4965075955@nixpkgs.nixlore.dev>
In-Reply-To: <540099@nixpkgs.nixlore.dev>
References: <540099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540099#issuecomment-4965075955
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 540099 -p nixosTests.keycloak`
Commit: [`2feb8804f34eab8e0647d860d8f442794826b723`](https://github.com/NixOS/nixpkgs/commit/2feb8804f34eab8e0647d860d8f442794826b723) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2feb8804f34eab8e0647d860d8f442794826b723..pull/540099/head))
Merge: [`7623f1aa66e984bdb53817adb715815325f0cd44`](https://github.com/NixOS/nixpkgs/commit/7623f1aa66e984bdb53817adb715815325f0cd44)

Logs: https://github.com/ap-1/nixpkgs-review-gha/actions/runs/29303091764/attempts/1

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- nixosTests.keycloak.mariadb
- nixosTests.keycloak.mysql
- nixosTests.keycloak.postgres

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- nixosTests.keycloak.mariadb
- nixosTests.keycloak.mysql
- nixosTests.keycloak.postgres

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- nixosTests.keycloak.mariadb
- nixosTests.keycloak.mysql
- nixosTests.keycloak.postgres
