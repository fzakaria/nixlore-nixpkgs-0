From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cgit-pink: remove
Date: Wed, 21 Jan 2026 16:30:25 +0000
Message-ID: <482339.r3688175874@nixpkgs.nixlore.dev>
In-Reply-To: <482339@nixpkgs.nixlore.dev>
References: <482339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482339#pullrequestreview-3688175874
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I did look into picking all the relevant patches from `cgit` `master` and still unreviewed patches in order to make it build. This is [possible](https://git.sterni.lv/cgit-pink/log/), but there are quite a few patches that are necessary (and some of the git updates haven't even been applied on cgit master…).

So I'm inclined to agree with you since I don't see picking an infinite number of patches as very sustainable. Also I can't claim that I'm in a position to review git version update patches with any authority.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
