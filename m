From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basicswap: 0.19.2 -> 0.19.5
Date: Wed, 02 Dec 2026 19:59:04 +0000
Message-ID: <596148.rc4775199034@nixpkgs.nixlore.dev>
In-Reply-To: <596148.patch.cc4ebb1709d8@nixpkgs.nixlore.dev>
References: <596148@nixpkgs.nixlore.dev> <596148.patch.cc4ebb1709d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596148#discussion_r4775199034
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
> @@ -50,20 +50,19 @@ let
>        namecoin = namecoind;
>        monero = monero-cli;
>        wownero = wownero;
> -      #TODO: add pivx after it's not broken

Why's this line removed?
