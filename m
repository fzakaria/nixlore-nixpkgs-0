From: "bdim404" <bdim404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudflare-ddns: init at 2.0
Date: Thu, 14 Aug 2025 03:11:07 +0000
Message-ID: <433367.rc2275224171@nixpkgs.nixlore.dev>
In-Reply-To: <433367.rc2275212321@nixpkgs.nixlore.dev>
References: <433367@nixpkgs.nixlore.dev> <433367.rc2275212321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433367#discussion_r2275224171
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-ddns/package.nix b/pkgs/by-name/cl/cloudflare-ddns/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    bash
> +    curl
> +    jq
> +    coreutils
> +    gawk
> +    gnugrep
> +  ];
> +

Outdated
