From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix-build on musl
Date: Sat, 20 Jun 2026 12:14:03 +0000
Message-ID: <533444.c4757725553@nixpkgs.nixlore.dev>
In-Reply-To: <533444@nixpkgs.nixlore.dev>
References: <533444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533444#issuecomment-4757725553
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What irks me is the backlog of these patches. Firefox 146 isn't even from this year. I spend a lot of time testing Firefox ESR and rapid across 4 platforms and currently 3 release tracks (2\*4\*3=24). Releases for Rapid do happen weekly these days.

We can tell musl contributors that we only take patches, that they have submitted for upstream inclusion, so that our patch backlog most definitely gets pruned over time.

Mozilla is generally accepting of downstream issues and patches.
