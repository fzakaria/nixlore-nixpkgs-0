From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.10.5 -> 3.10.6
Date: Wed, 26 Nov 2025 03:24:26 +0000
Message-ID: <465138.c3578821400@nixpkgs.nixlore.dev>
In-Reply-To: <465138@nixpkgs.nixlore.dev>
References: <465138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465138#issuecomment-3578821400
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465138 --additional-package postfix.passthru.tests`
Commit: `4c48e9ea8e2f3323b5408c1702e58e7af0af2a7e`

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
