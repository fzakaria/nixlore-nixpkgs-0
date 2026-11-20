From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-commander-rs: 0.11.0 -> 1.0.1
Date: Fri, 20 Nov 2026 21:47:25 +0000
Message-ID: <591008.rc4648092910@nixpkgs.nixlore.dev>
In-Reply-To: <591008.patch.0856e3c139e7@nixpkgs.nixlore.dev>
References: <591008@nixpkgs.nixlore.dev> <591008.patch.0856e3c139e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591008#discussion_r4648092910
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-commander-rs/package.nix b/pkgs/by-name/ma/matrix-commander-rs/package.nix
> @@ -11,16 +11,16 @@
> [...]
>      repo = "matrix-commander-rs";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-eWD1nj+xRWNkyC3lM/hIZACI2i1Awl9NTgslR8rJZSc=";
> +    hash = "sha256-SyAKKSPGO8yjP3Pgsr2sPW5cpNyNLiYTy7CDDAXdztw=";
>    };
>  
> -  cargoHash = "sha256-OWuKwaJfwOAtwtN0so/afWeHq2oslAT2YahnJC0QB6w=";
> +  cargoHash = "sha256-X1xBhJ0B4FcC66qKtYZbcX2+92hy2R4fM/GYBI8AFTY=";

```suggestion
  cargoHash = "sha256-jsPrjoAovyGeXe+ZFs2iIHC6Bs1hZv0hTFNPvvSwoqQ=";
```
