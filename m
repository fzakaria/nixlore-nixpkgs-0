From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] postfix: 3.10.6 -> 3.10.7
Date: Mon, 08 Dec 2025 05:50:28 +0000
Message-ID: <468881.c3625090197@nixpkgs.nixlore.dev>
In-Reply-To: <468881@nixpkgs.nixlore.dev>
References: <468881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468881#issuecomment-3625090197
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468881 --additional-package postfix.passthru.tests`
Commit: `44648cdd944c73f18471b4da076d7ea727eb9f06`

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
