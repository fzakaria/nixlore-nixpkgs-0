From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.10.6 -> 3.10.7
Date: Sun, 07 Dec 2025 01:06:48 +0000
Message-ID: <468489.c3621446490@nixpkgs.nixlore.dev>
In-Reply-To: <468489@nixpkgs.nixlore.dev>
References: <468489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468489#issuecomment-3621446490
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468489 --additional-package postfix.passthru.tests`
Commit: `3e92bfe0ff9a1215a76e4ad097c57c203fcd26ee`

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- mailman-hyperkitty.dist (mailmanPackages.mailman-hyperkitty.dist)
- mailman.dist (mailmanPackages.mailman.dist)
- postfix
- postfix.passthru.tests.postfix
- postfix.passthru.tests.postfix-raise-smtpd-tls-security-level
