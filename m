From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadcn: 2.0.3 -> 3.7.0
Date: Fri, 30 Jan 2026 23:11:46 +0000
Message-ID: <485385.rc2748335882@nixpkgs.nixlore.dev>
In-Reply-To: <485385.rc2748283831@nixpkgs.nixlore.dev>
References: <485385@nixpkgs.nixlore.dev> <485385.rc2748283831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485385#discussion_r2748335882
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadcn/package.nix b/pkgs/by-name/sh/shadcn/package.nix
> @@ -31,7 +31,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        ;
>      pnpm = pnpm_9;
>      fetcherVersion = 1;

it did the trick :+1:
