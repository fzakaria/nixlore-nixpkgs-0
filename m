From: "notaclementine" <notaclementine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazyspotify: init at 0.5.1
Date: Mon, 25 May 2026 15:32:30 +0000
Message-ID: <524059.rc3298945521@nixpkgs.nixlore.dev>
In-Reply-To: <524059.rc3298941178@nixpkgs.nixlore.dev>
References: <524059@nixpkgs.nixlore.dev> <524059.rc3298941178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524059#discussion_r3298945521
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyspotify/package.nix b/pkgs/by-name/la/lazyspotify/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  libvorbis,
> +  makeWrapper,
> +  pkg-config,
> +  stdenv,
> +  versionCheckHook,
> +  wl-clipboard,
> +  xclip,
> +  xsel,

yeah makes sense I'll change it
