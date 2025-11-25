From: "echozio" <echozio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piko: init at 0.10.0
Date: Tue, 25 Nov 2025 17:30:27 +0000
Message-ID: <460880.rc2560854143@nixpkgs.nixlore.dev>
In-Reply-To: <460880.rc2560793044@nixpkgs.nixlore.dev>
References: <460880@nixpkgs.nixlore.dev> <460880.rc2560793044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460880#discussion_r2560854143
X-GitHub-Login: echozio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piko/package.nix b/pkgs/by-name/pi/piko/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "andydunstall";
> +    repo = "piko";
> +    tag = "v${version}";
> +    hash = "sha256-2fQQNVUnQVhDHVJwpLs/1Is9N9paq9izvrlrFVzRgfk=";
> +  };
> +
> +  vendorHash = "sha256-pkUVp9O8VrfRmZtWDgFj/hqlqQsfEhnPPe6Hi92d3eU=";
> +

good call, added
