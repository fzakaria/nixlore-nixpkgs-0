From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update on 2025-07-24
Date: Fri, 25 Jul 2025 13:29:23 +0000
Message-ID: <428161.rc2231090682@nixpkgs.nixlore.dev>
In-Reply-To: <428161.rc2230450556@nixpkgs.nixlore.dev>
References: <428161@nixpkgs.nixlore.dev> <428161.rc2230450556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428161#discussion_r2231090682
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -174,18 +176,14 @@ in
>  
>        # TODO: remove with new nvim-web-devicons release
>        # Disabled devicons test because we have old version as dep and fzf-lua checks for a new icon

yeah, they haven't done a release since may 2024. :S
