From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.frama-c-luncov: init at 0.2.4
Date: Mon, 22 Dec 2025 13:59:23 +0000
Message-ID: <471623.c3682192123@nixpkgs.nixlore.dev>
In-Reply-To: <471623@nixpkgs.nixlore.dev>
References: <471623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471623#issuecomment-3682192123
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @vbgl and @stepbrobd (as neither @ethancedwards8 nor myself can merge)

I think the package is fine, the build failure on `aarch64-darwin` seems to be related to `frama-c` not building and unrelated to this package, right?
