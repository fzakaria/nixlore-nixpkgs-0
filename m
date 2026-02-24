From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gearmulator: init at 2.1.1
Date: Tue, 24 Feb 2026 15:40:45 +0000
Message-ID: <478311.rc2847932843@nixpkgs.nixlore.dev>
In-Reply-To: <478311.rc2794844169@nixpkgs.nixlore.dev>
References: <478311@nixpkgs.nixlore.dev> <478311.rc2794844169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478311#discussion_r2847932843
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gearmulator/package.nix b/pkgs/by-name/ge/gearmulator/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +    libXcomposite
> +    libXcursor
> +    libXinerama
> +    libXrandr
> +    libXtst
> +    libXdmcp
> +    libXext
> +    libXtst

Fixed both issues in latest commit.
