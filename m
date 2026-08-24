From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/scion: use new json schema and update CLI flags
Date: Mon, 24 Aug 2026 14:58:39 +0000
Message-ID: <555078.c5397058801@nixpkgs.nixlore.dev>
In-Reply-To: <555078@nixpkgs.nixlore.dev>
References: <555078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555078#issuecomment-5397058801
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no idea whatsoever why they would have changed 42 -> 15. Perhaps they used an LLM to assist their writing?

Maybe they were trying to make it seem more serious, departing from the obvious pun.
Coincidentally, I dropped one on the recent PR[^1] to Scion. (Innocuous, since the code only tests for the **presence** of the env var `CI`, not its value).

Must be the Universe, trying to restore balance ;-P

[^1]: https://github.com/NixOS/nixpkgs/blob/5f655640060b7c5f3fae7c97f81dae6779e770f1/pkgs/by-name/sc/scion/package.nix#L50
