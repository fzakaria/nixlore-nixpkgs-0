From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smolsonic: init at 0.10.0
Date: Thu, 08 Oct 2026 12:19:56 +0000
Message-ID: <563369.c6059711254@nixpkgs.nixlore.dev>
In-Reply-To: <563369@nixpkgs.nixlore.dev>
References: <563369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563369#issuecomment-6059711254
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution to Nixpkgs. Unfortunately, Nixpkgs is a very large repository, and must be somewhat critical when adding new packages. In this case upstream looks to still be immature, and doesn't seem to have many users. See [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) for more info. Additionally, upstream already vendors a `flake.nix`,  so I see little benefit to upstreaming this into nixpkgs.
