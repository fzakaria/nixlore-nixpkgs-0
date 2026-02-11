From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: fix path to wine executable
Date: Wed, 11 Feb 2026 16:43:49 +0000
Message-ID: <489196.c3885633084@nixpkgs.nixlore.dev>
In-Reply-To: <489196@nixpkgs.nixlore.dev>
References: <489196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489196#issuecomment-3885633084
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix! My bad for missing.

FWIW, I have been meaning to the (adding version, not bumping) backport of this in 25.11 in Nix's own CI (to test symlink stuff, which is new in Wine) but haven't gotten around to it yet.
