From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.slixmpp: 1.17.0 -> 1.18.0
Date: Sat, 05 Dec 2026 12:41:39 +0000
Message-ID: <594621.rc4811015965@nixpkgs.nixlore.dev>
In-Reply-To: <594621.rc4803561502@nixpkgs.nixlore.dev>
References: <594621@nixpkgs.nixlore.dev> <594621.rc4803561502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594621#discussion_r4811015965
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poezio/package.nix b/pkgs/by-name/po/poezio/package.nix
> @@ -29,6 +29,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      dependency-groups
>      setuptools
>      slixmpp

I've added both now since they declare it.
