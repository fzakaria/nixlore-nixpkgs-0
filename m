From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.9.4 -> 0.9.5
Date: Wed, 11 Mar 2026 20:49:40 +0000
Message-ID: <498756.rc2920927833@nixpkgs.nixlore.dev>
In-Reply-To: <498756.patch.0f365fdff1f7@nixpkgs.nixlore.dev>
References: <498756@nixpkgs.nixlore.dev> <498756.patch.0f365fdff1f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498756#discussion_r2920927833
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
> @@ -10,16 +10,16 @@
> [...]
> -    hash = "sha256-WtNnBw0/eAz/uO/dlD2yRZHW38CXIT8zhh4lZ3HaIFs=";
> +    hash = "sha256-ymxT6AGBDTfiMbpU4Ou/SwAnUZF3vKvtt/BgWRtQTJc=";
>    };
>  
> -  cargoHash = "sha256-8SLBsYtO6qVihc/C9R3ZptHCKgl2iXiQrOWqgDBXdTc=";
> +  cargoHash = "sha256-G1RLUFnQVX6tbLIF6ql6RDGZUwGPGFBHgx15KT3/tNQ=";
>  
>    cargoPatches = [ ./Cargo.patch ];

What's wrong with upstream Cargo.lock?
