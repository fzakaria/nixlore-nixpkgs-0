From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytsurf: init at 3.1.8
Date: Thu, 18 Sep 2025 14:33:48 +0000
Message-ID: <443934.rc2359631567@nixpkgs.nixlore.dev>
In-Reply-To: <443934.patch.d0a438b96ab8@nixpkgs.nixlore.dev>
References: <443934@nixpkgs.nixlore.dev> <443934.patch.d0a438b96ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443934#discussion_r2359631567
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytsurf/package.nix b/pkgs/by-name/yt/ytsurf/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    ffmpeg
> +    mpv
> +    chafa
> +    curl
> +    jq
> +    xh
> +    fzf
> +  ];

Don't need this. 
```suggestion
```
