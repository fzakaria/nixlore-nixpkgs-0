From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: init darwin at 10.9.6.2
Date: Tue, 28 Oct 2025 04:10:10 +0000
Message-ID: <454489.rc2467817546@nixpkgs.nixlore.dev>
In-Reply-To: <454489.rc2466962859@nixpkgs.nixlore.dev>
References: <454489@nixpkgs.nixlore.dev> <454489.rc2466962859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454489#discussion_r2467817546
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
> @@ -28,110 +33,69 @@
> [...]
> +      nspr
> +      nss
> +      pango
> +      pciutils
> +      udev
> +      xorg
> +      ;
> +  }

Kindly refer to previous discussion on the topic here: https://github.com/NixOS/nixpkgs/pull/449760#discussion_r2423512267.
