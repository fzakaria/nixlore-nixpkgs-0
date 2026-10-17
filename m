From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: add patches for CVE-2026-56288, CVE-2026-56289
Date: Sat, 17 Oct 2026 23:23:19 +0000
Message-ID: <575363.c6243025153@nixpkgs.nixlore.dev>
In-Reply-To: <575363@nixpkgs.nixlore.dev>
References: <575363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575363#issuecomment-6243025153
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575363 --checkout commit --tests --package stdenv --package gnupatch`
Commit: `6f7e21e38de1e47bb21a595a6ef2b36664c4587f`

---
### `x86_64-linux`

  ✅ 2 tests built:

- stdenv.tests.inputDerivationRequiredSystemFeatures
- stdenv.tests.succeedOnFailure

  ✅ 2 packages built:

- gnupatch
- stdenv

---
### `aarch64-linux`

  ✅ 2 tests built:

- stdenv.tests.succeedOnFailure
- stdenv.tests.inputDerivationRequiredSystemFeatures

  ✅ 2 packages built:

- gnupatch
- stdenv

---
### `aarch64-darwin`

  ✅ 2 tests built:

- stdenv.tests.succeedOnFailure
- stdenv.tests.inputDerivationRequiredSystemFeatures

  ✅ 2 packages built:

- stdenv
- gnupatch
