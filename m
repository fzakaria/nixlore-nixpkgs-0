From: "AnnoyingRain5" <AnnoyingRain5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3beans: init at 0-unstable-2026-06-17
Date: Thu, 02 Jul 2026 01:58:25 +0000
Message-ID: <528345.rc3509993615@nixpkgs.nixlore.dev>
In-Reply-To: <528345.rc3507465305@nixpkgs.nixlore.dev>
References: <528345@nixpkgs.nixlore.dev> <528345.rc3507465305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528345#discussion_r3509993615
X-GitHub-Login: AnnoyingRain5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_3/_3beans/package.nix b/pkgs/by-name/_3/_3beans/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    wxwidgets_3_3
> +  ];
> +  buildInputs = [
> +    libepoxy
> +    portaudio
> +  ];
> +
> +  installPhase = ''

Done!
