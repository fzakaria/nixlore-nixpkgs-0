From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsChecked, pkgsParallel, pkgsStrict, pkgsStructured: init
Date: Tue, 16 Jun 2026 06:15:25 +0000
Message-ID: <531835.c4715550162@nixpkgs.nixlore.dev>
In-Reply-To: <531835@nixpkgs.nixlore.dev>
References: <531835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531835#issuecomment-4715550162
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Based on top of [pkgsStrict: init #481485](https://github.com/NixOS/nixpkgs/pull/481485)

I meant to suggest that it'd be nice to base directly on that PR's original commit, instead of cherry-picking it or rebasing it onto another base.

If the original commit was used, I believe GitHub would recognize that PR as being merged by this one, and this one wouldn't need rebasing if the other was merged first.
