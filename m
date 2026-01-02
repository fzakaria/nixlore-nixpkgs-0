From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: add MinGW support for 3.13+
Date: Fri, 02 Jan 2026 16:56:44 +0000
Message-ID: <476281.r3623524773@nixpkgs.nixlore.dev>
In-Reply-To: <476281@nixpkgs.nixlore.dev>
References: <476281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476281#pullrequestreview-3623524773
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not convinced we should carry 28(!) patches, that will not be consistently upstreamed to CPython and there's no way I'm rebasing such a series or blocking on some other upstream source until they are refreshed.
