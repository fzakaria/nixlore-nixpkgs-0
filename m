From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Fri, 10 Apr 2026 09:52:27 +0000
Message-ID: <474696.rc3063490674@nixpkgs.nixlore.dev>
In-Reply-To: <474696.rc3059678027@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.rc3059678027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r3063490674
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4-qt/package.nix b/pkgs/by-name/sh/shadps4-qt/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    }"
> +  ];
> +
> +  meta = {
> +    inherit (shadps4.meta)
> +      platforms
> +      license
> +      maintainers

Hi,

Yes, I'd be happy to continue working on it, even though I'm less active on this package at the moment.
If no one else is taking care of it, I'll try to maintain it.

Best Regards
