From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "minimal-bootstrap.glibc: 2.42 -> 2.44"
Date: Thu, 13 Aug 2026 16:15:32 +0000
Message-ID: <552117.r4929198440@nixpkgs.nixlore.dev>
In-Reply-To: <552117@nixpkgs.nixlore.dev>
References: <552117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552117#pullrequestreview-4929198440
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Maybe we need a follow up PR with some nix logic or a quick script that checks that packages in minimal-bootstrap are <= to the versions in stdenv/top-level?

Reviewed-by: 06kellyjac <06kellyjac@users.noreply.github.com>
