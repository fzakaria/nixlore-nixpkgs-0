From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: replace copy_from_vm -> copy_from_machine
Date: Mon, 27 Jul 2026 12:38:59 +0000
Message-ID: <546280.c5091389744@nixpkgs.nixlore.dev>
In-Reply-To: <546280@nixpkgs.nixlore.dev>
References: <546280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546280#issuecomment-5091389744
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 546280 -p nixosTests.goupile -p nixosTests.gitlab`
Commit: [`0a8b54c2f766f2fbad263151db363ae6c00ac4bc`](https://github.com/NixOS/nixpkgs/commit/0a8b54c2f766f2fbad263151db363ae6c00ac4bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a8b54c2f766f2fbad263151db363ae6c00ac4bc..pull/546280/head))
Merge: [`57bb840c768c927c3a395018f46e145337f6d8ea`](https://github.com/NixOS/nixpkgs/commit/57bb840c768c927c3a395018f46e145337f6d8ea)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/30265222558/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 3 tests built:

- nixosTests.gitlab.gitlab
- nixosTests.gitlab.runner
- nixosTests.goupile

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- nixosTests.gitlab.runner
- nixosTests.goupile

  :white_check_mark: 1 test built:

- nixosTests.gitlab.gitlab
