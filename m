From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon.elementary-monitor: 0.17.2 -> 8.0.0
Date: Sun, 12 Oct 2025 02:35:33 +0000
Message-ID: <450691.rc2423293689@nixpkgs.nixlore.dev>
In-Reply-To: <450691.rc2423243816@nixpkgs.nixlore.dev>
References: <450691@nixpkgs.nixlore.dev> <450691.rc2423243816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450691#discussion_r2423293689
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reco/package.nix b/pkgs/by-name/re/reco/package.nix
> @@ -2,30 +2,42 @@
> [...]
>    pantheon,
>    gst_all_1,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "reco";
> -  version = "5.0.2";
> +  version = "5.1.0";

Done!
