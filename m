From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: harden systemd service
Date: Thu, 16 Apr 2026 22:09:48 +0000
Message-ID: <487933.r4124726571@nixpkgs.nixlore.dev>
In-Reply-To: <487933@nixpkgs.nixlore.dev>
References: <487933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487933#pullrequestreview-4124726571
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've deployed this to my setup, it appears to be working fine.

Also, related: #377827

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487933 --package lldap.tests`
Commit: `a8442bd3b7b3be9ef7eb05193bf70b3ccf937744`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lldap.tests.lldap

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
