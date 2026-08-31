From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shinestacker: init at 1.16.2
Date: Mon, 31 Aug 2026 01:37:16 +0000
Message-ID: <498415.rc3891169919@nixpkgs.nixlore.dev>
In-Reply-To: <498415.rc3888065190@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev> <498415.rc3888065190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415#discussion_r3891169919
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shinestacker/package.nix b/pkgs/by-name/sh/shinestacker/package.nix
> @@ -0,0 +1,68 @@
> +{
> +  lib,
> +  python314,

It does require 3.12 or 3.14.
