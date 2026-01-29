From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages.image-nvim: 1.3.0-1 -> 1.4.0
Date: Thu, 29 Jan 2026 18:01:36 +0000
Message-ID: <484742.c3819313397@nixpkgs.nixlore.dev>
In-Reply-To: <484742@nixpkgs.nixlore.dev>
References: <484742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484742#issuecomment-3819313397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we move on to a manual declaration, can you implement it in pkgs/top-level/lua-packages.nix as `image-nvim = callPackage ../development/lua-modules/image.nvim { };` like luv does ?

done

> we have readline manually defined there but it should probably be moved as well

also done

> Also could you replace me as a maintainer since I moved on to snacks.nvim seeing the issues I had with image.nvim ?

done
