From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: add types json from pkgs.formats
Date: Thu, 18 Dec 2025 01:08:36 +0000
Message-ID: <470842.rc2629139366@nixpkgs.nixlore.dev>
In-Reply-To: <470842.rc2617543818@nixpkgs.nixlore.dev>
References: <470842@nixpkgs.nixlore.dev> <470842.rc2617543818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470842#discussion_r2629139366
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -72,23 +71,11 @@ let
>    mkStructuredType =
>      {
>        typeName,
> -      nullable ? true,

That'd be great.
Small PRs are faster.
