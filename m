From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-slack: 26.09.1 -> 26.10
Date: Fri, 16 Oct 2026 17:54:49 +0000
Message-ID: <574901.r5551667252@nixpkgs.nixlore.dev>
In-Reply-To: <574901@nixpkgs.nixlore.dev>
References: <574901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574901#pullrequestreview-5551667252
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`allowInsecure` due to libolm vulnerabilities

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574901 --extra-nixpkgs-config '{ allowInsecurePredicate = x: true; }'`
Commit: `043fe14f892bc104cb0e56c0cd4a3a8c14ca40e6`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mautrix-slack

Reviewed-by: BonusPlay <BonusPlay@users.noreply.github.com>
