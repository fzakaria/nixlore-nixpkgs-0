From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] postfix: 3.11.6 -> 3.11.7
Date: Thu, 10 Sep 2026 02:01:31 +0000
Message-ID: <561475.c5611540238@nixpkgs.nixlore.dev>
In-Reply-To: <561475@nixpkgs.nixlore.dev>
References: <561475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561475#issuecomment-5611540238
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561475 --additional-package postfix.tests`
Commit: `a0be236f5bf78fe9e51e81d1dd1222e10a7fdb88`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- postfix
- postfix.tests.postfix
- postfix.tests.postfix-raise-smtpd-tls-security-level
