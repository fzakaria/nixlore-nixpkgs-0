From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.plopp: 26.4.1 -> 26.4.2
Date: Sun, 26 Apr 2026 15:04:58 +0000
Message-ID: <513618.r4177072330@nixpkgs.nixlore.dev>
In-Reply-To: <513618@nixpkgs.nixlore.dev>
References: <513618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513618#pullrequestreview-4177072330
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- [Upstream diff](https://github.com/scipp/plopp/compare/26.4.1...26.4.2) looks unproblematic
- Verified that all of `python3{13,14}Packages.plopp` build on `x86_64-linux` (i.e., cannot reproduce the GHA failure)

Reviewed-by: thunze <thunze@users.noreply.github.com>
