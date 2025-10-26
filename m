From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: drop outdated flags from setupHook
Date: Sun, 26 Oct 2025 06:06:20 +0000
Message-ID: <455592.c3448046878@nixpkgs.nixlore.dev>
In-Reply-To: <455592@nixpkgs.nixlore.dev>
References: <455592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455592#issuecomment-3448046878
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd really just consider that as re-enabling builds rather than rebuilds as they did't even eval before https://github.com/NixOS/nixpkgs/pull/455455.
Personally I'd like https://github.com/NixOS/nixpkgs/pull/455458 to be merged first, but I'm probably not in a position to decide whether it could target master directly.
