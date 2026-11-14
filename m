From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: skip flaky TestView port collision test
Date: Sat, 14 Nov 2026 15:39:19 +0000
Message-ID: <585109.c6879906999@nixpkgs.nixlore.dev>
In-Reply-To: <585109@nixpkgs.nixlore.dev>
References: <585109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585109#issuecomment-6879906999
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 585109`
Commit: [`c2cb449bff25a6fdde4b6096dd6392fc10cb41a5`](https://github.com/NixOS/nixpkgs/commit/c2cb449bff25a6fdde4b6096dd6392fc10cb41a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2cb449bff25a6fdde4b6096dd6392fc10cb41a5..pull/585109/head))
Merge: [`12158886374932f48e6dc0ac5856932fb9b9a128`](https://github.com/NixOS/nixpkgs/commit/12158886374932f48e6dc0ac5856932fb9b9a128)

Triggered by @evanwporter (115374841)
Logs: https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/43610032795/attempts/1

---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- coredns
- kuma-experimental
- kuma

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- coredns
- kuma
- kuma-experimental

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- coredns
- kuma
- kuma-experimental
