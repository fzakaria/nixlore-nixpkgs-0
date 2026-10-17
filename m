From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {python3Packages.,}aocd: rename to advent-of-code-data, clean up
Date: Sat, 17 Oct 2026 16:32:09 +0000
Message-ID: <572496.c6236699955@nixpkgs.nixlore.dev>
In-Reply-To: <572496@nixpkgs.nixlore.dev>
References: <572496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572496#issuecomment-6236699955
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on `master` and removed the commit that enabled `__structuredAttrs` as that's now the default for `buildPython*`.
