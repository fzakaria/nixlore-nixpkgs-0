From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openclaw: 2026.6.11 -> 2026.6.33
Date: Sat, 25 Jul 2026 15:58:10 +0000
Message-ID: <544629.c5079157943@nixpkgs.nixlore.dev>
In-Reply-To: <544629@nixpkgs.nixlore.dev>
References: <544629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544629#issuecomment-5079157943
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully this PR + the backport (tbd) will fix some security issues we've received.

- #545329
- #539894
- #544620
- #544138

I think two of them are already resolved on unstable, but 26.05 still only has `v2026.5.7`.
