From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vampire: 5.0.1 -> 5.1.0
Date: Mon, 31 Aug 2026 19:18:10 +0000
Message-ID: <553227.rc3897599483@nixpkgs.nixlore.dev>
In-Reply-To: <553227.patch.f86f140f62d0@nixpkgs.nixlore.dev>
References: <553227@nixpkgs.nixlore.dev> <553227.patch.f86f140f62d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553227#discussion_r3897599483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vampire/package.nix b/pkgs/by-name/va/vampire/package.nix
> @@ -13,34 +13,55 @@
>        hash = "sha256-Bv7+0J7ilJNFM5feYJqDpYsOjj7h7t1Bx/4OIar43EI=";

Why do we use an older z3 version here?
