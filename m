From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Wed, 11 Feb 2026 02:33:09 +0000
Message-ID: <487341.c3881771129@nixpkgs.nixlore.dev>
In-Reply-To: <487341@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#issuecomment-3881771129
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff I tried compiling xdialdr with musl when not on x86_64-linux, but that also doesn't work (it's a known issue upstream that hasn't been fixed yet).

That having been said I still think this is ready to merge. Do you have any additional comments or feedback that you'd like me to address?
