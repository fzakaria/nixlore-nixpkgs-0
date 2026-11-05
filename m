From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] webkitgtk_6_0: 2.54.1 -> 2.54.2
Date: Thu, 05 Nov 2026 16:39:21 +0000
Message-ID: <583655.r5788492987@nixpkgs.nixlore.dev>
In-Reply-To: <583655@nixpkgs.nixlore.dev>
References: <583655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583655#pullrequestreview-5788492987
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that all of `webkitgtk_{4_1,6_0}{,.tests}`, `devhelp`, and `epiphany` build on `x86_64-linux`
- Verified basic functionality of `devhelp` and `epiphany` on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
