From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fladder: init at 0.9.0
Date: Sun, 21 Sep 2025 20:10:33 +0000
Message-ID: <432313.rc2366374772@nixpkgs.nixlore.dev>
In-Reply-To: <432313.rc2366029729@nixpkgs.nixlore.dev>
References: <432313@nixpkgs.nixlore.dev> <432313.rc2366029729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432313#discussion_r2366374772
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    libpulseaudio
> +    libuchardet
> +    libunwind
> +    libva
> +    libvdpau
> +    lua
> +    mujs
> +    nv-codec-headers-11

Indeed, I remove everything I could
