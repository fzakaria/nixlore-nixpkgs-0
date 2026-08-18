From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ipykernel: 7.1.0 -> 7.3.0
Date: Tue, 18 Aug 2026 19:46:22 +0000
Message-ID: <553922.rc3807391289@nixpkgs.nixlore.dev>
In-Reply-To: <553922.patch.d3b85bcbe51f@nixpkgs.nixlore.dev>
References: <553922@nixpkgs.nixlore.dev> <553922.patch.d3b85bcbe51f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553922#discussion_r3807391289
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipykernel/default.nix b/pkgs/development/python-modules/ipykernel/default.nix
> @@ -11,25 +11,25 @@
> [...]
>    matplotlib-inline,
> -  nest-asyncio,
>    packaging,
>    psutil,
>    pyzmq,
>    tornado,
>    traitlets,
> +  nest-asyncio2,

Please maintain the alphabetical order.
