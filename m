From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: fix build
Date: Wed, 25 Nov 2026 01:37:46 +0000
Message-ID: <592763.c7149770023@nixpkgs.nixlore.dev>
In-Reply-To: <592763@nixpkgs.nixlore.dev>
References: <592763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592763#issuecomment-7149770023
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 592763 --tests`
Commit: [`92b03f1f2bd69ea794a14b39268b1ed865da4275`](https://github.com/NixOS/nixpkgs/commit/92b03f1f2bd69ea794a14b39268b1ed865da4275) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92b03f1f2bd69ea794a14b39268b1ed865da4275..pull/592763/head))
Merge: [`b01d92e053ab6f558462f7213fb1fe0ac6dabb84`](https://github.com/NixOS/nixpkgs/commit/b01d92e053ab6f558462f7213fb1fe0ac6dabb84)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/45526093106/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- sing-box.tests.sing-box
:white_check_mark: 1 package built:

- sing-box

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sing-box
:grey_question: 1 package not supported on this runner:

- sing-box.tests.sing-box

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- sing-box.tests.sing-box
:white_check_mark: 1 package built:

- sing-box
