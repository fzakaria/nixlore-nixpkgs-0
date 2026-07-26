From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rounded-mgenplus: use mirror URL, modernize, add shadowrz to maintainers
Date: Sun, 26 Jul 2026 17:22:48 +0000
Message-ID: <544411.rc3653021235@nixpkgs.nixlore.dev>
In-Reply-To: <544411.patch.a91423266a9f@nixpkgs.nixlore.dev>
References: <544411@nixpkgs.nixlore.dev> <544411.patch.a91423266a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544411#discussion_r3653021235
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rounded-mgenplus/package.nix b/pkgs/by-name/ro/rounded-mgenplus/package.nix

This changes the output directory from `share/fonts/rounded-mgenplus/` `share/fonts/truetype/`. Which is fine, I guess?
