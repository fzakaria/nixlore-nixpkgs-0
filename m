From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-26.05] gnome: 50.2 -> 50.3
Date: Sat, 08 Aug 2026 21:23:01 +0000
Message-ID: <550560.r4889801786@nixpkgs.nixlore.dev>
In-Reply-To: <550560@nixpkgs.nixlore.dev>
References: <550560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550560#pullrequestreview-4889801786
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- In addition to the nixpkgs-review run above, I verified that all of `{glycin-loaders,libglycin,mutter}.passthru.tests` build on `x86_64-linux`
- Verified basic functionality of GNOME in a VM

Reviewed-by: thunze <thunze@users.noreply.github.com>
