From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygobject3: 3.56.2 -> 3.56.3
Date: Wed, 10 Jun 2026 22:49:52 +0000
Message-ID: <530394.r4472201144@nixpkgs.nixlore.dev>
In-Reply-To: <530394@nixpkgs.nixlore.dev>
References: <530394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530394#pullrequestreview-4472201144
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Upstream changelog looks harmless
- Verified that all of `python3{13,14}Packages.pygobject3` and `gnome-music` build (and `gnome-music` runs) on `x86_64-linux` after rebasing on the merge base between `master` and `staging` (1fcf7c4aa31e19e619977872f8a68ea562a972e9 at the time of writing)

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
