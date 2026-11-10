From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelfed: 1.12.9 -> 1.15.2
Date: Tue, 10 Nov 2026 08:30:35 +0000
Message-ID: <534327.c6762725088@nixpkgs.nixlore.dev>
In-Reply-To: <534327@nixpkgs.nixlore.dev>
References: <534327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534327#issuecomment-6762725088
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e9e0d4e`](https://github.com/Defelo/nixpkgs-review-gha/commit/e9e0d4ed67929fb223fc0f71f06b73495e6ea4d1))

Command: `nixpkgs-review pr 534327 -a pixelfed.passthru.tests`
Commit: [`9cab3ac92b2db80c480746620fedede66d6b7455`](https://github.com/NixOS/nixpkgs/commit/9cab3ac92b2db80c480746620fedede66d6b7455) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9cab3ac92b2db80c480746620fedede66d6b7455..pull/534327/head))
Merge: [`2c279e334aa4dd65a300afd754410e4bf3c6c406`](https://github.com/NixOS/nixpkgs/commit/2c279e334aa4dd65a300afd754410e4bf3c6c406)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/42782180397/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- pixelfed
- pixelfed.passthru.tests.standard

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- pixelfed.passthru.tests.standard

  :white_check_mark: 1 package built:

- pixelfed
