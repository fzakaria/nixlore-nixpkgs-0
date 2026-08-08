From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jsoncons: 1.8.1 -> 1.9.0
Date: Sat, 08 Aug 2026 15:18:02 +0000
Message-ID: <550324.c5226728266@nixpkgs.nixlore.dev>
In-Reply-To: <550324@nixpkgs.nixlore.dev>
References: <550324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550324#issuecomment-5226728266
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550324`
Commit: [`c4c9dffcb1798de9b171b1bd1bb1513f7d9f2fbd`](https://github.com/NixOS/nixpkgs/commit/c4c9dffcb1798de9b171b1bd1bb1513f7d9f2fbd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4c9dffcb1798de9b171b1bd1bb1513f7d9f2fbd..pull/550324/head))
Merge: [`ce35ede341eefeff09bc44a4e7c839a97efaa3fb`](https://github.com/NixOS/nixpkgs/commit/ce35ede341eefeff09bc44a4e7c839a97efaa3fb)

Triggered by @sikmir (688044)
Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/31262011047/attempts/1

---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- bt-migrate
- irods
- irods-icommands
- jsoncons
- kvrocks
- prometheus-kvrocks-exporter
- sail-riscv
- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 8 packages built:

- bt-migrate
- irods
- irods-icommands
- jsoncons
- kvrocks
- prometheus-kvrocks-exporter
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
