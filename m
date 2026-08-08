From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jsoncons: 1.8.1 -> 1.9.0
Date: Sat, 08 Aug 2026 07:23:46 +0000
Message-ID: <550324.c5225111404@nixpkgs.nixlore.dev>
In-Reply-To: <550324@nixpkgs.nixlore.dev>
References: <550324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550324#issuecomment-5225111404
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 550324`
Commit: [`c45f51440e7c395f612f6b4510b92884c7b58f5c`](https://github.com/NixOS/nixpkgs/commit/c45f51440e7c395f612f6b4510b92884c7b58f5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c45f51440e7c395f612f6b4510b92884c7b58f5c..pull/550324/head))
Merge: [`30e411ef2f1a6b86a24b3eeb39de01f8a2e66a93`](https://github.com/NixOS/nixpkgs/commit/30e411ef2f1a6b86a24b3eeb39de01f8a2e66a93)

Triggered by @sikmir (688044)
Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/31244053863/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- kvrocks
- prometheus-kvrocks-exporter
:white_check_mark: 6 packages built:

- bt-migrate
- irods
- irods-icommands
- jsoncons
- sail-riscv
- tests.config-nix-unit

---
### `aarch64-linux`
:x: 2 packages failed to build:

- kvrocks
- prometheus-kvrocks-exporter
:white_check_mark: 6 packages built:

- bt-migrate
- irods
- irods-icommands
- jsoncons
- sail-riscv
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- kvrocks
- prometheus-kvrocks-exporter
- sail-riscv
:white_check_mark: 3 packages built:

- bt-migrate
- jsoncons
- tests.config-nix-unit
