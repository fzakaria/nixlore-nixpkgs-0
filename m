From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glib: fix MinGW build
Date: Wed, 12 Aug 2026 21:24:07 +0000
Message-ID: <514333.r4921251043@nixpkgs.nixlore.dev>
In-Reply-To: <514333@nixpkgs.nixlore.dev>
References: <514333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514333#pullrequestreview-4921251043
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Welcome to nixpkgs! 🌟

- Diff LGTM
- Verified that both `glib` and `pkgsCross.mingwW64.glib` build on `x86_64-linux` after rebasing on the merge base between `master` and `staging` (fd285fb00511ad28b570e9c42bb48c5bbb6e8d20 at the time of writing)

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
