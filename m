From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtorrent-rasterbar: 2_0_x -> 2_1_x
Date: Tue, 03 Nov 2026 16:52:36 +0000
Message-ID: <560248.rc4457810585@nixpkgs.nixlore.dev>
In-Reply-To: <560248.rc4457784170@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev> <560248.rc4457784170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248#discussion_r4457810585
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc-bittorrent/package.nix b/pkgs/by-name/vl/vlc-bittorrent/package.nix
> @@ -4,7 +4,7 @@
>    autoreconfHook,
>    boost,
>    fetchFromGitHub,
> -  libtorrent-rasterbar,
> +  libtorrent-rasterbar-2_0_x,

(ditto for all other occurrences)
