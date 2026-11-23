From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] postfix: 3.11.7 -> 3.11.8
Date: Mon, 23 Nov 2026 23:11:39 +0000
Message-ID: <592252.c7116660743@nixpkgs.nixlore.dev>
In-Reply-To: <592252@nixpkgs.nixlore.dev>
References: <592252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592252#issuecomment-7116660743
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592252 --additional-package postfix.tests`
Commit: `39a05c44e7b06bb7405cb56a7cd0f8239014c94a`

---
### `x86_64-linux`

  ✅ 2 tests built:

- postfix.tests.postfix-raise-smtpd-tls-security-level
- postfix.tests.postfix

  ✅ 3 packages built:

- postfix
- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
