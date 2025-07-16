From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-ld: 2.0.4 -> 2.0.5
Date: Wed, 16 Jul 2025 09:21:13 +0000
Message-ID: <425731.rc2209777203@nixpkgs.nixlore.dev>
In-Reply-To: <425731.patch.d709e7915788@nixpkgs.nixlore.dev>
References: <425731@nixpkgs.nixlore.dev> <425731.patch.d709e7915788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425731#discussion_r2209777203
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-ld/package.nix b/pkgs/by-name/ni/nix-ld/package.nix
> @@ -8,20 +8,20 @@
> [...]
>      repo = "nix-ld";
>      rev = version;
> -    hash = "sha256-ULoitJD5bMu0pFvh35cY5EEYywxj4e2fYOpqZwKB1lk=";
> +    hash = "sha256-7ev9V128h7ZWi9JsFje6X1OzE5maJfmBMkxohxQysOA=";
>    };
>  
>    # Submitted upstream: https://github.com/nix-community/nix-ld/pull/169
>    patches = [ ./rust-1.88.patch ];

Need to drop this patch now.
