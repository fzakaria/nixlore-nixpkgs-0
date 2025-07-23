From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.05] mastodon: 4.3.9 -> 4.3.10
Date: Wed, 23 Jul 2025 20:23:07 +0000
Message-ID: <427774.rc2226578837@nixpkgs.nixlore.dev>
In-Reply-To: <427774.rc2225927077@nixpkgs.nixlore.dev>
References: <427774@nixpkgs.nixlore.dev> <427774.rc2225927077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427774#discussion_r2226578837
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
> @@ -5,20 +5,19 @@
>    patches ? [ ],
>  }:
>  let
> -  version = "4.3.9";
> +  version = "4.4.2";

oops, should be fixed now
