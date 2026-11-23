From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.11.7 -> 3.11.8
Date: Mon, 23 Nov 2026 19:43:18 +0000
Message-ID: <592203.c7112006483@nixpkgs.nixlore.dev>
In-Reply-To: <592203@nixpkgs.nixlore.dev>
References: <592203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592203#issuecomment-7112006483
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592203 --tests`
Commit: `12709567f2609dc9fdd7193dc255b0cbc88b7c9a`

---
### `x86_64-linux`

  ✅ 3 tests built:

- mailman.tests.mailman (mailman-hyperkitty.tests.mailman, mailmanPackages.mailman-hyperkitty.tests.mailman, mailmanPackages.mailman.tests.mailman)
- postfix.tests.postfix
- postfix.tests.postfix-raise-smtpd-tls-security-level

  ✅ 3 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- postfix
