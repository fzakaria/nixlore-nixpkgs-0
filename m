From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: isolate and clean containers with cgroup v2
Date: Thu, 03 Dec 2026 05:11:41 +0000
Message-ID: <595905.c7368475960@nixpkgs.nixlore.dev>
In-Reply-To: <595905@nixpkgs.nixlore.dev>
References: <595905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595905#issuecomment-7368475960
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595905`
Commit: [`fe747fad019f5c26a096448860c681b05ceb676d`](https://github.com/NixOS/nixpkgs/commit/fe747fad019f5c26a096448860c681b05ceb676d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe747fad019f5c26a096448860c681b05ceb676d..pull/595905/head))
Merge: [`a20f6cb76e3116e259a87a23640010b9b5b35054`](https://github.com/NixOS/nixpkgs/commit/a20f6cb76e3116e259a87a23640010b9b5b35054)

Triggered by @BenZuckier (39951657)
Logs: https://github.com/anteriorcore/nixpkgs-review-gha/actions/runs/47036625102/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 1 test built:

- nixosTests.simple-container

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 1 test built:

- nixosTests.simple-container

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
