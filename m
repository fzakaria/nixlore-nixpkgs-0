From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuba: 0.9.2 -> 0.10.0
Date: Thu, 07 Aug 2025 03:20:41 +0000
Message-ID: <431565.rc2258820117@nixpkgs.nixlore.dev>
In-Reply-To: <431565.patch.bf34865e9e19@nixpkgs.nixlore.dev>
References: <431565@nixpkgs.nixlore.dev> <431565.patch.bf34865e9e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431565#discussion_r2258820117
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuba/package.nix b/pkgs/by-name/tu/tuba/package.nix
> @@ -24,25 +25,26 @@
> [...]
>    libspelling,
> +  webkitgtk_6_0,
>    webp-pixbuf-loader,
>    icu,
>    gst_all_1,
>    clapper-unwrapped,
>    # clapper support is still experimental and has bugs.
>    # See https://github.com/GeopJr/Tuba/pull/931

Is this comment still relevant?
