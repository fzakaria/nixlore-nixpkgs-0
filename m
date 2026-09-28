From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: drop useless dependency for Windows; mark as supported
Date: Mon, 28 Sep 2026 09:32:58 +0000
Message-ID: <565671.r5336585700@nixpkgs.nixlore.dev>
In-Reply-To: <565671@nixpkgs.nixlore.dev>
References: <565671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565671#pullrequestreview-5336585700
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested using `nix build .#pkgsCross.mingw-msvcrt-x86_64.go` just need to migrate branches to staging.

Reviewed-by: eveeifyeve <eveeifyeve@users.noreply.github.com>
